

export  class  messageObj {
  sender:string = '';
  msg:ResourceStr = ''
}



@Observed
export class Item {
  id:number = 0;
  image:Resource = $r('app.media.Public_avatar');
  name:string = '';
  message:Array<messageObj> = [];
  isNewMessage:boolean = false;
  time:ResourceStr = '';
  @Track isTop:boolean = false;
}


export  class  CommonConstants {
  static readonly MESSAGE_LIST:Item[] = [
    {
      id:0,
      image:$r('app.media.avatar_pink'),
      name:'Jack',
      message:[
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'myself',
          msg: $r('app.string.Just_went_out')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.Where_are_you')
        },
        {
          sender: 'others',
          msg: $r('app.string.have_arrived_at_the_coffee_shop')
        }
      ],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 1,
      image: $r('app.media.avatar_blue'),
      name: 'Tom',
      message: [
        {
          sender: 'others',
          msg: $r('app.string.go_eat_together')
        }
      ],
      isNewMessage: true,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 2,
      image: $r('app.media.avatar_purple'),
      name: 'Sam',
      message: [{
        sender: 'others',
        msg: $r('app.string.No_problem')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 3,
      image: $r('app.media.avatar_blue'),
      name: 'Taylor',
      message: [{
        sender: 'others',
        msg: 'ok'
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 4,
      image: $r('app.media.avatar_purple'),
      name: 'John',
      message: [{
        sender: 'others',
        msg: $r('app.string.Nice_day')
      }],
      isNewMessage: true,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 5,
      image: $r('app.media.avatar_pink'),
      name: 'Mark',
      message: [{
        sender: 'others',
        msg: $r('app.string.Ok')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 6,
      image: $r('app.media.avatar_pink'),
      name: 'Peter',
      message: [
        {
          sender: 'others',
          msg: $r('app.string.Dont_have_time')
        }
      ],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 7,
      image: $r('app.media.avatar_purple'),
      name: 'Daniel',
      message: [{
        sender: 'others',
        msg: $r('app.string.Completed')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 8,
      image: $r('app.media.avatar_blue'),
      name: 'David',
      message: [{
        sender: 'others',
        msg: $r('app.string.Where_are_you')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 9,
      image: $r('app.media.avatar_pink'),
      name: 'Linda',
      message: [{
        sender: 'others',
        msg: $r('app.string.Half_past_eight')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 10,
      image: $r('app.media.avatar_blue'),
      name: 'Jennifer',
      message: [{
        sender: 'others',
        msg: $r('app.string.Come_on')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 11,
      image: $r('app.media.avatar_purple'),
      name: 'Susan',
      message: [{
        sender: 'others',
        msg: $r('app.string.Not')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    },
    {
      id: 12,
      image: $r('app.media.avatar_blue'),
      name: 'Betty',
      message: [{
        sender: 'others',
        msg: $r('app.string.No_problem')
      }],
      isNewMessage: false,
      time: $r('app.string.Message_time'),
      isTop: false
    }
  ]
}
