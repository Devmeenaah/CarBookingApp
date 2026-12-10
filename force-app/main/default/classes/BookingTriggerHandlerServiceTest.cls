@IsTest
private class BookingTriggerHandlerServiceTest {
    @IsTest
    static void expandsSingleAndConcatenatedRanges() {
        Assert.areEqual('bcd', BookingTriggerHandlerService.expandRanges('a-e'));
        Assert.areEqual('by', BookingTriggerHandlerService.expandRanges('a-cx-z'));
        Assert.areEqual('dc', BookingTriggerHandlerService.expandRanges('e-b'));
    }

    @IsTest
    static void returnsEmptyStringForNullInput() {
        Assert.areEqual('', BookingTriggerHandlerService.expandRanges(null));
    }
}
