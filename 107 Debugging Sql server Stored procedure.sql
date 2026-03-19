Create procedure spPrintEvenNumbers
@target Int
as 
Begin
	Declare @StartNumber Int
	Set @StartNumber = '1'

	While (@StartNumber  < @target)
	Begin
		If (@StartNumber%2 = 0)
		Begin
			Print @startNumber
		End
		Set @StartNumber = @StartNumber + 1
	End
	Print 'Finished printing even numbers till' + RTRIM(@target)
End