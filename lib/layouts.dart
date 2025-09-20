import 'dart:ui';

import 'package:flutter/material.dart';

class Layouts extends StatefulWidget {
  const Layouts({super.key});

  @override
  State<Layouts> createState() => _LayoutsState();
}

class _LayoutsState extends State<Layouts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: Text("Layouts"),
        actions: [
          Icon(Icons.home),
          Icon(Icons.search),
          Icon(Icons.phone),
          IconButton(onPressed: () {}, icon: Icon(Icons.android_rounded)),
        ],
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.home)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.yellow, Colors.yellow],
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "layouts",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                Image(image: AssetImage("images/mk1.jpg")),
                Text('hi')
              ],
            ),
            Text('hii'),
            Column(children: [Text('hii'), Text('hiii')]),
            Row(
              children: [
                Text('hii'),
                Text('hii'),
                Row(children: [Text('hii')]),
                Card(child: Text('hi')),
                Card(child: Icon(Icons.search)),
                Card(
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.access_time),
                  ),
                ),
              ],
            ),
            Image(image: AssetImage("images/mk1.jpg")),
            Image.network(
              "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxIQEBAQEhIQFRUQEBUVEBYVFRUQDxUVFREXFhUVFRUYHSggGBolGxUVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OGxAQGy0fICAtLS0tLS0tLS0tLSstLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0rLS0tLS0rLS0tLf/AABEIALcBEwMBIgACEQEDEQH/xAAcAAABBQEBAQAAAAAAAAAAAAACAAEDBAUGBwj/xAA/EAABAwIDBQYDBQcCBwAAAAABAAIRAyEEEjEFQVFhkQYTInGBoTKxwQcUQtHwI1JygqLh8WKyFSQzQ5KT8v/EABoBAAMBAQEBAAAAAAAAAAAAAAECAwAEBQb/xAArEQACAgIBBAEDAwUBAAAAAAAAAQIRAxIhBBMxQVEUIqEFkcEyUnGB4RX/2gAMAwEAAhEDEQA/AOqFFSCkrQapW0wvLWRn0UqKYpowxXO6Tikj3BG0VWsKINKvsw6k+7o9wk5xM8AogSrxw6HuEe4gboqhxRBxVg0E3dI7xNsiIOType6TiktujWiFKFP3SXdo7oFohypZVN3aWRHuA4IcqWVTZEsi3cNwQZU2VT5UxajuakQFqEhWMqEsR3DSICEJCsFiE00d0bUrkISFOaaE01tkHUgIQEKwaaA00dkHUrlqjc1WTTKA0yhshtSo5ijcxXDTUbqa2wyiUnU1C5ivOpqJ1NbYOpRNNJWjTSW2Dqb4pqRrFLCS8tTJubYICIBOCEQKopCNhsKkDlECiBTJiNEgcnlBKUoi0GUyDMlmRSNQSSGUkTUFKUoU0pkg0HKaUMpSm1NQUpIZSlHU1BQmhKUpW1MNCbKilNK1MIJamLURTLUECExajhKEA2RFqEtU+RIMQbG2IO7S7pWRTRBiRsHcKRoKN1BaOVLKhYVlZlnDoHYZapYhNNLsxlmZjnCp1qd2ktux+8GaSB1JWAU6gkc2zRTNMpZCruUJ8oVUHuFMAqRrVOaacMTWK5kQCINUmRPlRFciPIiFJHCNqIrkyMUkXdKQJ0RdmQmim7lWIShNZt2VTRQmmrsJi1HZmWRlLKkGq06kh7tNsNuQ5EsimypZVrNsQ5EsinDU+VawblfImyK0Gp8qFm3KmRPkVnKmLUrZtyvlSyqctQkJQ7EcJlIQhShsBKERQlKwjFMUiUJKVsZISSGU6UahwUQKjBRAoIzRICnBQAogU6EaDBTygBTymQtBynBQAogUwtBSnlCnCIKCTymThEUeU8pgEQCagClOlCc21t7JkgWMlCJsHeE+VHVgtAZU+VFCeEdTWQ1nhjXPdYMaXO32AkryztD9qNdhc2hQpMEkNNTM9xE2OUER5XXqePqZKbriSLfr9ar5/wC2mCIrPO8uJdPO/S6pCKvkaKuLYL/tP2pmnv2ROnc0sv8Atn3XoP2d/aP9/qfdcS1jK5BNJzJFOrAktykktfF4kyAdIXiddt1PsXEmjisNWacvdYim8nSwqDN6RKvLHFrwRTdn1QQhKkcEDlxNFUyMoCUblG5TaKIYlCSkSgJSsokOShJTEoSUrHSEShLkxKAlIx0h5SQSkgNRKEQTgJnvA1VdBAgiCoVtpMbqQp8Him1BIIKbUzg0rLITpQnhHUmxwnTAIgE2orHCcJAIkdRGxwiATNIUgCZQFYwChx2Mp0GGpUdlaCBoXOJJgNa0XcTwCsgLhu1mIFXFljnxSwlMF948bxe/EhzW8pcmqjQjs6Llfti6T3dGWglsuN84MQIsY3nQG0lcxjtpVauI8dWPAXEZi0NAIFh6hNWxNQllVuVtEeEPHiZT3SWt+GJm+5V9v06bGx/3IOcgzItN+FgjFSfJ1aY48UbmycUzKy+ZzsxablxDTGpvuK3sF2jbSzMf3j4giIc9smMviIkWsvNsDiX03UC1zZcSxwdeWuc1wy+RzH1K1sf2hpUWF0S6o4ZRoTBgdSrxltwzlyYkm2ekbC27h8ax76Dye7fkqNc0sex0TDgeW8WWmAuf7E7JOGwxc9uWpianfVQdWlzWhrTwhrRbiSugBQcUnwQMrb2NphrmEmWZSRzcDlEa7ifReZbTqUmGriKxAzYhgAc4MIYw5iWyZM5QIFzPCV1f2qbYbhaNB5IzOc8MaSACQBc74EjqvBMbijUe57iXOeZc4/EeQ4N4BUhi35fCKrOsUVStj7QqsdUc5sBrnEgDcCZAVrsxs84vGYbDN1q1mA8mg5nn0aHH0WO5yYOgggkEGQRYg8QVbtqqs5nlcpXR9euQELhfsa2xWxWAqd/UdUNDEGkxzr1MndU3gOcbuMvIk3gBd0VxTjTovF2iJ6icpnKJyi4lYkJQEo3KNyk0XQJKAlDUqgalQDFNO9K4llBsnJQEpi5Rl6GoyiHKSilJDUfUkbtakfxDqsLtbtUilNN1+q8fq46oNHu6rrcE9zsJLiScu9e1HpFF2+Tx31tr7VTMavjKrzLnuvzXVdidu90e6qExPhJXLAKRq6p4Yzjqzkx9ROEtvJ7bSxzCJkIvvzOIXkdLalRrYzO6qSjtJxOrj6lQXQL2y76+PqJ6s/aTG6uCjp7ZpHRzeq8yxeLziJPVLCUQLyR6po9BGvIkuv54j+T1ZuPZxCixu0GhhIIXCU32+Ix5oTi92Yn1WXRL5M+tXwdHQ7Rx8Q37luYTa7HCZXAOeFZwz5VJ9LCrXBOPWTunyegjaDIJkQBJXnfaTGGq6qaYgPJLoiXH/UeivbYrDD0gAfE4AuPCYhseqw8JiWAS4gSN97zwXl5EnOl4R62FOMN2uWKjiT8ALX5mgZy0Uy8C4pV2ARnaJAcP/rO2iwCmGUyXd3LWkiSGEgho5CAPIK9i6bHA1KbgYH7QCM0fvRy+XkuVx/amkwljGuqEWJByM8gd/oIVlFvgV5YpX4LRxzaZZUcCO4DybxGdhAEn+VVuy/bHGtxndYZ8OxDmUm0yO8YIdDH5TOgMkgaSdy1ew2PFStXxAcAQAG05BqNloBd5QDfmutO2nA3cZ910Yumk1ZxZuqSl8nf4KtU7tnfd33mX9p3ZJpZt+UuAMeaze0Ha/B4Af8xWAcRLabQalZw4hjbgczA5ridtdthhqRIOao4fs2zqeLuDR/ZeOY/GvrVH1HuLnvcXPcficT9NwG4ADcg8FP7hFm2XCOg+0HtONp4s1x3jabGBlBjyA5rYlxIaSJc6TroANy5Zw5lNKdOkvRNtgEHinvyRJLUjbM7P7N+23/DKlQVGOfRrAZ2sjOHtPhe2SAbEgjfbgvZ9j9scHjGk0KzXECXMILKrRMSWOvHMW5r5mVrA419Go2oxxa5uh+YcN7TwSyxRkUhlcT6dO02fvBC/HsiZC8rpbR76jTrNtnZJAM5XaObPIghZOI2xVByy/qUfoVV2b6+K8xPYKm1qY/EFXqbZp38QXjFTH1OLupQMr1C4CXX5pH0UfkrH9QXqB2faXtI8uy0zA4rDwO2qzagJcSJuqWMw7mgOKjo1xCp2YKFJGXVZHk2k6XweiM7VUwBmcJWhS2zSLc2YLynGDO2Vlvxj2+EOPVcq6O/J25P1KKfEbPWavamkCRmFkl48cQTvSVPoofJz/wDqT/tRcweF70wF2lOiKeFy78q47YeJ7t8lauO2xmsDZdUeWee+F4GRhZLtoXVjD4skhV2RFWbjMGXCVpbH2dmmVXwuPDWeisbI221tQgqMpyfB1RxwXJHiNlkP3rPxdF7TYldTU2vTLty5vtBtMA+FGM37EljjZLRqODFUbXIdqs+hjnP3mELaxzQulLi0eX9Uu44UdHhsYDAJXRbGpNqPG9rfFUO4N5+ei8+xVUtEgwvSNmYY4XA0aT7PeO9rcczxIaf4WwPMFQ6jL28d+2d/Tw7uXSuF5MPtViTVqON43eSoYTZbn087QDxFpR7TxAnzKDB7R7p06h3xDcvIhXs9/JdUjJxtbISCXBwm2kLhsQ2HPAEDMYC9S27RpYphc2zxcefArzHaVnuJH+RZdcFR52WTl5L3ZDGMoYylUqOLWmWOO4B7YBdynKT5L1DbNJlOk+q5wDWNknXpxK8Uc3z/ADW1V23UqYWnQcTDDB5hvwTyv/SurHk1tHHlx7NMr7Txpqvc4/iNuTRoFRmyRKjqHcpSlbstGNKiQJs3C/HglRw76mmnRO9hbYiOH+UqmvCKywzUdnF0/dcClKUySayVBSjn+35IAhqGxRugUekfZextelVpOgmlUmP9D22/qa9anaHDU6JGlyuF7BbYOGxrIaXNxEUnAagl4yu9D7ErpO12ILqg5FPCbbFnBVZjbQxbQ6y2dkYVtQB0Lk8Ybrquy1Y5Y5KjfBOPDNHaNJrsrLXQ0+zoDS5VcY8/eGea6x7v2H8pQSDKXJxFakLtG4rGx2zy25WnhzL3fxfVTbe+AKzinGyKk7o5Y00lahJQpluBYjBlolUu8U1bahcIVDMSkC5FnVauCcA1Y1Nyt4eujGvZubtGv36jFSDIKqB2awWlQwoLBKKUW6KSckrADybyVWrsLzeVZdSI0ChY4yquMFG/ZJOcpV6ZLh8PlGqeQDKM1JCrVDdc6yyZd9Dhh91G/wBlsIMVi6THAFjJqVAdC1l4PEFxaPVdj2irlzyL218yua+zANOLrcfuj8v/ALaU/RdP2ho5ZO8397Lh6qUnKmd/RxhG2jicYb9VC9p/Lepa7fFr+gna2UiXovJ82VH1S3SVzG2WZnOO83/XRdRWZque2g4Ne4n8IAjnEx7q2M481WYgTh27krO0MNkyvbOWo0EcnXBb1BhZ+b5LoujlolJUbKbnSQCYEnkJSpsdUOVoJ4wNPM7gtzZ7O6BiCQ1xdwNo6CfZGMNk36SCmt4x+Wl/qwMNTa1g1jgdJ+qlADtZM/qwT0aToBki8afQ+RTVKpkt4GOdvJeY7s+4x6qCX4Ia2EYdLHlfruVZ+CNog+xV1zoMWJ3D5eSOixxzE6RPCLzP9JHqVSOWcfZw5+i6bLzrX+OP+fgz24N/LqosbhXNbO6RPBaTyG5ZvmE2vvIg+oKr7QZmY0MJ8T2gbgSbD0lUWWbdM48/6f00MMpRu0vn+AOztYMxOHefw1mn+oLqtuYoPfPNcRhNRycPmtl9UuXdjfB85kuxYkyVv9mKwG/cubeU9HFlhsnslTs6zGYgCs0k710rdqU3USJGhXmr3vqXum76owESUVMzi2a1DEgPP8R+aPbWOa5oAXMGu4ITXcd6PddULpzZe+8JKs1pKdT3LaEJoHerOFpDerlUS2I4dYFvLVVMO7xjhm6wPqk2Q2lF77mPaVExgB8lFXxZGkxuPJDDjlP74sfUi/QouSMky5SblfP4XQR6z+SuYhzgSBpEFVa3iAy6AQDpcWHWPdSCtmL+Uk79TxGsfRLHJ9tFHj+4mY7I1pcbuuBvA4nzUFeqMx3ZhKDEPzCeXhG4AKrRqFzsp4Ittq2BUnSLJqwPMKwxmcF3BVKMGGHfbyM6qxhZFJ38Y+X9kqfsNPxZvdgMV3O0KMNLhWDqToEkB8HNHAFrSeUrr+1uJl5A0HRYn2TZ82NdAyimxpJ+LNL3BrTwhrp/lRbUqk554xzkc+F/Zc3VO5nZ0cajbMOob+qLMRIH5qSqyP8AxJjyufZR0XagDXqpFwzSz67uC5Tauzi15zZvGS5pILZE/RdjTp6GdT8hv9lPjcKMTRNMxOrHHVp/WqtBWc+Uydm4SjUw9NrwDLJI3XJP1WVU7LUg4wXuB0BcLeoE+6iHeMMXGoI4EEiOeiu4PFOHjIs0xO4mCQOjSu9atJSPKk5JuiHuBSdi6bQGtJYWgaCMwI/29VQwjCXPMEhrfFHMgRG+QTblyWliHl1errLmm25oPivxu33VLCVMhfMgPAAi9vEM3nIlLmnWN0dHRYnPqI/v+3P8E2GcS3LYw0RJzCQIcI3iJKDGy0NYIiC4xYnMeIO4CPQ8VawuGPd583iyl4EQMmZrRJ3fETHAKltJh/Zi8taS/cRLi93TNHovKo+nWapNJspzrlAloveTqBbirOJqxOXRwYLzBlri70l/tyQ4Rh/bCYhjsxOggAz7T6FSjDSXAk+Gq0W1/wCmRb1a1NRGedyfwQ0nGWSz4Y4mfGTHzQ4tgNEukjuxLfQtcCPUnorddsCBEA1A3jc5QfLXqo8Zhc0tmGvGUO1EgZSY6dUUuSjyLJF38MwMGyKgbf4hu9VqVBBQ0cO2lUJ1JJEm0Ancjc0ly9CFrhny8mmIsJEqAMutUYU5VRdTg6o8oDr0XWYoNbCqV8VmTVaRAItIg+hQ4anM+VkiYzu6IcTTvI0IBHS49CgZQNjzWs+hmY0fuz0MK5hsA0ME6yVt+BljtlanQsLJlbfXAMBJTtlKQFEB8C06BNVwFwLCBBi+rgJ9wq+CfDgSfKPcqzWrWzep6W+SnsPSqyv3LDSa4wSXOkcG+IfPLdR136Nj4MjRwjL4vWVYLwQRAgm3mDJHKY9k9VgAm0yBbTT+yOwKFlDh3ZMDNnb5TFusp2sBhwibSNNIEon1gYMmQPLySLZI0Ex0KTah1ySOaBmGogRx/Wqo0aZ71gA+Fxzc5megV6rVuBvi3AwpcGwMhwvBM3uZTvLwBY7fBXbhJqyLaEciCJ+q1WUAWZQQCRJ0ieKz6tbI6JmBE6+assr/AAn0dvtCl3Ghko3R2/YPB9xhqzwQDWcHtFvhYInq9w/knesvbECprb+9yo8LtMMZRAIIpUsrtxcHiXA+UkKDEYoPMkyTy3fopZyt2Vx1FURYmATIMzlIPDK0T7lV6RGYAeR+pRV6bw2dzvh32iR81Rp1Cwk8vKZ4dVooaUka1R4kQfh/X5rSc9vxtynOL5ZiTciN1/kubp4kQdTIjSCLyJVzDVxGUzf03KsJasjN2Uq7Glzp3k5TuEvdr6z0VPFB4YYAADHZSYjPNz56j1UuNYWuBmReI1gPPvdW3V/A6k45pYQCLb2lpM77DorPLfJz6rwZGIxADKbw0TTczvDpJLHT7kqy+i11NsCDUBcTYwxriWlu8F2ZS1sMyXMPiaBmMH4oJdHqYUVcuygAeJwbEagcOsKE5WmjpwT7c1Mg2fWJFRz5hwABBBjxZi0jy3HcLKSth2vuSDbxEiC4PgutuMBoBVXDuh0G2ec278LhCuYEML3AifDbd4f1CmkUydQpS2KuEpZCWvjxNHEfEAY56R/MUWYeKZ8bXuJ3zaOgYPUlWq7w+XREC0X0t9Aq1NsNqZjGjgf4rEeVgikI8xQABcJJGkx9Oi08ThzTp02m+WsYcIcIyyXHh8QULsKGFgeHQ5jXcwTw4buivYgMAa3NUBFMNcS3UDT6dEyXKGj1OsWn8UUnYRr9Y1MHkBJ9lFSgRbQ+ZhSYuPCQY+KBuO4nqY9FXawyGiSSJFr8x1XSp+zgcUaOCa5+6yKtsrV3L6qu3aJY0iDw4KWljHupkwYBPMyN3urKcGuSLxyvgo46h47bxfoiw+H7sXO+fTf7JUqkkkkydZ6IcTXLh+S52/R01yXxVa0aaD2KhxWKgAib8NbhVW1JsdTF/QTPFSvAAA3flf6pXOh6sgGGLryeiSmFYiyS3cYNEUmGLjjoiL/CeJ9hKZzADbQpiLgKYH4LOHqEXt68FI54cwCLzI91Se2BPUcEVGpr5SjQLGc4tOuqt0KovcxGmm4x81SrPziRuUbHGJ6rNATo067pg8JTHFQ1QU3SAeSF7dDuU2h1JhOqzdSiudJVZr4F07QCZR1Es13vlgA0MIn1i0RPxCPfVZoxQENRuqTvWRRyLxxLixwJ+HToqDcWTru16yp6FQZT7qoWCZREb4L2HxAzMsSJ0i8eauV6hEZQbG+8wslh4blcY92Wc3nxQoymSurZH0y3xDg4cTKsveXOHhAJPsPoqFUiWzuS+8gOBJPKFmYtYxrWglrhJ1EyVVDrh0XZ8Kr1qpcSghxIO4Igtll9EvOckDiNFNgmNa4hx0mI56oaNaxJv53UVOtd0iL+iDCi0WNDiWnwxETqoMTWkZSYE2Hkos0Sb3O5Vq7d4JvosnYLJ3uG+bGQgxGIe6Lqs5/FE1wJiSnYFyTZQROabR5JmPuIEkcBe/8AhS0mAaAck2TxToRpCyC7Qxpk5s0nnzHNBVaeOm/eTMklFmImTqbpu9Db68ELGQLqwNovx3oSdQoH1ZM9UqtXQDctQLDZU8/yRPqzZVxV15oS+FqDZMXkJ1X79JCg2Jj7Dkpg6Y5J0lgA1au7qo6Q1SSTPwL7CDMoPsnwZuWnemSWN7LHdx4Tv0Q1YAhJJL7C/BUe/cjz2hMkmEGzRdE16SSxienVhsKN9SUkkaMSUibKw5xASSQMKlUJ1RhslMkp+yi/pJG4eT5J+5MwnSWY8UgspYIVapa6SSwjIH1TCgbXSSQSA0J1VHTMiUklaPgVkjasIu9m6SSDGKrq5JQF6SSKFIw5SU7p0lgkLzBTl6ZJYwKSSSxj/9k=",
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
      ),
    );
  }
}
