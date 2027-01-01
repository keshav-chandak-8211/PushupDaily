import SwiftUI

struct ContentView: View {
    @AppStorage("completedDates") private var completedDatesRaw = ""
    private let calendar = Calendar.current

    private var completedDates: Set<String> {
        Set(completedDatesRaw.split(separator: ",").map(String.init))
    }

    private var todayKey: String {
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }

    private var target: Int {
        min(calendar.component(.day, from: Date()), 31)
    }

    private var isCompleted: Bool {
        completedDates.contains(todayKey)
    }

    private var monthName: String {
        Date.now.formatted(.dateTime.month(.wide).year())
    }

    private var completedThisMonth: Int {
        let prefix = Date.now.formatted(.dateTime.year().month(.twoDigits)) + "-"
        return completedDates.filter { $0.hasPrefix(prefix) }.count
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.055).ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("PUSHUP")
                            .font(.system(size: 13, weight: .black, design: .rounded))
                            .tracking(3)
                            .foregroundStyle(Color.orange)
                        Text("DAILY")
                            .font(.system(size: 30, weight: .heavy, design: .rounded))
                            .tracking(-1)
                    }
                    Spacer()
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.orange)
                        .frame(width: 48, height: 48)
                        .background(Color.orange.opacity(0.12), in: RoundedRectangle(cornerRadius: 15))
                }
                .padding(.top, 18)

                Spacer(minLength: 32)

                VStack(spacing: 12) {
                    Text("TODAY'S CHALLENGE")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .tracking(2.2)
                        .foregroundStyle(.white.opacity(0.5))

                    ZStack {
                        Circle()
                            .stroke(.white.opacity(0.07), lineWidth: 12)
                        Circle()
                            .trim(from: 0, to: isCompleted ? 1 : 0.08)
                            .stroke(Color.orange, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                        VStack(spacing: 0) {
                            Text("\(target)")
                                .font(.system(size: 88, weight: .black, design: .rounded))
                                .contentTransition(.numericText())
                                .foregroundStyle(.white)
                            Text("PUSH-UPS")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .tracking(2)
                                .foregroundStyle(.white.opacity(0.55))
                        }
                    }
                    .frame(width: 260, height: 260)
                    .padding(.vertical, 12)

                    Text(isCompleted ? "Challenge completed. Nice work!" : "Your goal for \(Date.now.formatted(.dateTime.weekday(.wide)))")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(isCompleted ? Color.orange : .white.opacity(0.6))
                        .multilineTextAlignment(.center)
                }

                Spacer(minLength: 30)

                Button(action: toggleCompletion) {
                    HStack(spacing: 10) {
                        Image(systemName: isCompleted ? "checkmark.circle.fill" : "checkmark")
                            .font(.system(size: 17, weight: .bold))
                        Text(isCompleted ? "COMPLETED TODAY" : "MARK AS COMPLETED")
                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                            .tracking(1)
                    }
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity)
                    .frame(height: 58)
                    .background(Color.orange, in: RoundedRectangle(cornerRadius: 18))
                }
                .buttonStyle(.plain)

                HStack(spacing: 12) {
                    statCard(title: "THIS MONTH", value: "\(completedThisMonth)", subtitle: "days completed")
                    statCard(title: "MONTH", value: monthName.uppercased(), subtitle: "fresh start")
                }
                .padding(.top, 14)

                Text("A new challenge every day. Consistency over perfection.")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.white.opacity(0.35))
                    .multilineTextAlignment(.center)
                    .padding(.top, 22)
                    .padding(.bottom, 12)
            }
            .padding(.horizontal, 24)
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: isCompleted)
    }

    private func statCard(title: String, value: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title)
                .font(.system(size: 9, weight: .bold, design: .rounded))
                .tracking(1.3)
                .foregroundStyle(.white.opacity(0.4))
            Text(value)
                .font(.system(size: value.count > 8 ? 15 : 25, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(subtitle)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 16))
    }

    private func toggleCompletion() {
        var dates = completedDates
        if dates.contains(todayKey) {
            dates.remove(todayKey)
        } else {
            dates.insert(todayKey)
        }
        completedDatesRaw = dates.sorted().joined(separator: ",")
    }
}
