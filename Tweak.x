#import <UIKit/UIKit.h>

// Hook UIViewController: mỗi khi một màn hình hiện ra trong app Cài đặt,
// hiện một nhãn nhỏ "Hello from tweak" rồi tự biến mất sau 2 giây.
%hook UIViewController

- (void)viewDidAppear:(BOOL)animated {
    %orig; // luôn gọi hàm gốc trước

    UILabel *label = [[UILabel alloc] init];
    label.text = @"Hello from tweak";
    label.textColor = UIColor.whiteColor;
    label.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.7];
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont boldSystemFontOfSize:14];
    label.layer.cornerRadius = 8;
    label.clipsToBounds = YES;
    label.frame = CGRectMake(20, 60, self.view.bounds.size.width - 40, 32);
    [self.view addSubview:label];

    [UIView animateWithDuration:0.5 delay:2.0 options:0 animations:^{
        label.alpha = 0;
    } completion:^(BOOL done) {
        [label removeFromSuperview];
    }];
}

%end

%ctor {
    NSLog(@"[HelloTweak] loaded");
}
