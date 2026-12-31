#include <string>
#include <algorithm>
#include <cctype>

// Simple C++ backend logic for CHARIVA (character scoring/search helper).
// This demonstrates the C++ backend component requested for the app.

extern "C" {

struct CharacterScore {
    int relevance; // 0-100
};

static std::string toLower(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c){ return std::tolower(c); });
    return s;
}

// Returns a simple relevance score for a query against a name+traits blob.
__declspec(dllexport) int chariva_score(const char* query, const char* blob) {
    if (!query || !blob) return 0;
    std::string q = toLower(query);
    std::string b = toLower(blob);
    if (q.empty()) return 0;
    if (b.find(q) != std::string::npos) {
        // base match + bonus for prefix
        int score = 60;
        if (b.rfind(q, 0) == 0) score += 25;
        if (b.find(q) == b.find(q)) score += 15;
        if (score > 100) score = 100;
        return score;
    }
    // partial char overlap heuristic
    int common = 0;
    for (char c : q) { if (b.find(c) != std::string::npos) common++; }
    return (common * 40) / (int)q.size();
}

__declspec(dllexport) const char* chariva_version() {
    return "CHARIVA C++ backend v1.0.0";
}

}
