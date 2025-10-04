import XCTest
@testable import AnimatedSwiftApp

final class AnimatedSwiftAppTests: XCTestCase {
    
    func testCardDataInitialization() throws {
        let card = CardData(
            title: "Test Card",
            description: "Test Description",
            icon: "star.fill",
            color: .blue
        )
        
        XCTAssertEqual(card.title, "Test Card")
        XCTAssertEqual(card.description, "Test Description")
        XCTAssertEqual(card.icon, "star.fill")
        XCTAssertEqual(card.isSelected, false)
    }
    
    func testSampleDataCount() throws {
        let sampleData = CardData.sampleData
        XCTAssertEqual(sampleData.count, 6)
    }
    
    func testSampleDataContent() throws {
        let sampleData = CardData.sampleData
        let firstCard = sampleData.first!
        
        XCTAssertEqual(firstCard.title, "Photos")
        XCTAssertEqual(firstCard.icon, "photo.fill")
        XCTAssertEqual(firstCard.isSelected, false)
    }
}
