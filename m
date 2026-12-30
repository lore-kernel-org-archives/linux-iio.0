Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626255;
	b=dLB66JH4/Sj7ciCtFKXgeINl4PrSB3y2Bix749I7AXB1epikXOJzzMgHlwco+MKMJiAg
	 8IBnsJHqN1zl2F87l03gLSQvpEqO1fS7vzuTBBdH1Vc/qZKjCyKA0ljnzmrf4Gd2Z+kJ+
	 2SNt6VwSjgTK24m90ucXeCniJ9vw8RVxVMIrro5csEOK21hP4+NX+U0qHYyrEz/bYY6RE
	 hhSgmAkyTNBvmN1C2wUzCKjfIa9gdCRJImyqFNehwV0LNUj2w4sDx9E5dVgdBhKMNkyxt
	 k8acaQXbT8s3UHuqpoSL1qmYWR+b6rIlaef5ym9g07TB3DCzyrp7UwTOnaHyQEieb9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626255;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4w6gny5dt/4AfIiwWFH+Yu3EtpaAuOKsbJKypjlFBNU=;
	b=3L4qRVa5vK56rcZOkwKvUxfo8O8+VJTvehdjQTtzN18pEX0UFt/8nAg+OsQxLWR18cen
	 PfzSJvR0feL3034bUYjuB/3clEWPxDS23JMDHQECiB7AxJVUblw71DgRmsvwPDGSMs45R
	 Fq1cZCKhPZaAM+W3M21a3O1FBbnMZfu2kdspTo8LCygx9M0VUct88MQWd2tZzX1YlYMXg
	 JyP12+jQX5F+RINMGwxq+r+sDqUrfhne7d440KvWD5Fb7vcsRCp5AG4cl7l19iibEWa0m
	 gBm+OjyMhe1ZgIZxuezW4GSOXFJQG/0T/6au0WBBr/98KnAPS7evklFoFOq6ihNMLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="N4KypW/w";
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4CD606A690
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4CD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N4KypW/w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626246; bh=4w6gny5dt/4AfIiwWFH+Yu3EtpaAuOKsbJKypjlFBNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4KypW/wnAgRTaBiFE1eAO7KRjepX4q6SdGpSXPzDb444Mh3hpZOB6f44AMFUlSZ9
	 8DpABQDkAdgf7RcLlbhAhZGQQUa7iKAjgyMdcljaZmY2nCs9UeQaZB75AKZlCqXSwp
	 n1CjyO48K8muoVRCrhkdLDaTBynTdlWr26FE3ldA=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 60291884; Wed, 30 Dec 2026 18:24:02 +0800
X-QQ-mid: xmsmtpt1798626244t4ax3uxdf
Message-ID: <tencent_5E920BDC50495DAA564B0557CE4110A98106@qq.com>
X-QQ-XMAILINFO: N2zgDHximsrqMQwSqT7s89NY1Qg6bnmVZYC89XCDPXLWHC1ZdSmCDnX6ZIhY8P
	 HiJEOJWv0W/PuUgzWgSPdczM8PfztM1q6kyhBM/oP4pCB4zayQ/2cmi94jUa/twk1A5GAKJkHJg8
	 Cs6JhkSW2aYGqSneULQYpxUTnFGeojCAdYnn/dCgerFjYhSYRnMGSjaona3lU57Aa+swLmKhTP2H
	 IN6iJMeRsdt2v2AyOuYR3u24+ZVpIW6U4rNRg0VSofhYHOYQFnEouldmMt3NGB98eU8e+YhO8Xxc
	 wHm74ZqJ7jqAjf4g12at2aV8jVhNM3dU5pRVDGujoqKImZQxRI11yabepJsp35qJTC7SqEzr58E2
	 VOnyatvqIluTij4xz3G4MuaukMavgYVI9C5JdfVq0Y4HZ0TF5sGr+dkYbemFEynkmj1fon9/vs31
	 zMemEcndcpjX4wIWZrywV705htGrX4v0LBJDRJKk9DA9pDx0EKkYjytrT4Ye2oO4HRWP7bAY/PZd
	 Fmo06VbKRj9eLBQ7tsZ6yzgvQAxN8x/06rflM6oNeDPx+f8B7gLlw6HqSdEMLmAOpJpG6L2alHnY
	 DmOK0qKpsY4s56xMnBAueAnm41QxcdapXWy8nQLfOAPm0DWPgwBABEd+SEMgVdOH/8WXFmkXrI9h
	 A/p2O+vYho5eacyKKxSWTmD7UGBEWTnvdma6E3ubnk89IO9R63VvibtY3vJFcNRyCBIWTodIBxJZ
	 VWu85MDh5EFcygnjIVSnAPjQYuQMcjLcSTK/bwOvdqM2eHV3Mdn0RlWNf8Umgy3yQdfV8DtKVfm1
	 Imb6B6qN9HOO309EQK6yxJhv6XQ3X6zgktKlwmPgsWpIhftTTa1cGub1dhV+63emacvIWQx7QnM+
	 WXEHtAXGq7pcHUV0OrfUXwyxWo+FqiqXkgD+k7Y8PK3UPOjtzKshud5dzIsYLIaoqWj5ak+PX3lJ
	 HZN+COGtWZKL/hQrGhClxDXOw5Vujx9lCmsNObki2UJFWGsZ3M1lybODdGwmsXyOISb7luP7+aDx
	 ho11+24f26Bgbhyh3eNKluB8TptCajAdR34OAZYxGjwguHqME1vQ9pXbkSavceE5oVFeBZ6D51Zv
	 5c244a4PA5G4gfMvE=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v2 1/3] iio: chemical: sgp40: fix indentation in sgp40_exp()
Date: Wed, 30 Dec 2026 18:24:00 +0800
X-OQ-MSGID: <20261230102402.147121-2-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230102402.147121-1-2653430692@qq.com>
References: <20261230102402.147121-1-2653430692@qq.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use tabs instead of spaces for indentation as reported by
checkpatch.pl. While at it, sort local variables in reverse xmas tree
order.

No functional change.

Signed-off-by: Congqiang Gao <2653430692@qq.com>
---
 drivers/iio/chemical/sgp40.c | 66 ++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index b2b5e32a9eb2..356ab207304e 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -105,41 +105,41 @@ static const struct iio_chan_spec sgp40_channels[] = {
 
 static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 {
-        u32 x, y, xp;
-        u32 factorial, divider, xmax;
-        int sign = 1;
+	u32 factorial, divider, xmax;
+	u32 x, y, xp;
+	int sign = 1;
 	int i;
 
-        if (exp == 0)
-                return 1 << power;
-        else if (exp < 0) {
-                sign = -1;
-                exp *= -1;
-        }
-
-        xmax = 0x7FFFFFFF / exp;
-        x = exp;
-        xp = 1;
-        factorial = 1;
-        y = 1 << power;
-        divider = 0;
-
-        for (i = 1; i <= rounds; i++) {
-                xp *= x;
-                factorial *= i;
-                y += (xp >> divider) / factorial;
-                divider += power;
-                /* divide when next multiplication would overflow */
-                if (xp >= xmax) {
-                        xp >>= power;
-                        divider -= power;
-                }
-        }
-
-        if (sign == -1)
-                return (1 << (power * 2)) / y;
-        else
-                return y;
+	if (exp == 0)
+		return 1 << power;
+	else if (exp < 0) {
+		sign = -1;
+		exp *= -1;
+	}
+
+	xmax = 0x7FFFFFFF / exp;
+	x = exp;
+	xp = 1;
+	factorial = 1;
+	y = 1 << power;
+	divider = 0;
+
+	for (i = 1; i <= rounds; i++) {
+		xp *= x;
+		factorial *= i;
+		y += (xp >> divider) / factorial;
+		divider += power;
+		/* divide when next multiplication would overflow */
+		if (xp >= xmax) {
+			xp >>= power;
+			divider -= power;
+		}
+	}
+
+	if (sign == -1)
+		return (1 << (power * 2)) / y;
+	else
+		return y;
 }
 
 static int sgp40_calc_voc(struct sgp40_data *data, u16 resistance_raw, int *voc)
-- 
2.34.1

