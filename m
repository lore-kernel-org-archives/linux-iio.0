Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626255;
	b=X9VHF93uQoFvjSJyf6NaE9pTq/21McaXdTdYCX+DlOU7V0oGzedbPzx1VCGHLzFpya5t
	 U0XvtfWAUiZAb/+CA5iFN2iaSrigKboOLYojJTEkpMuDzKlq7kNCtbUqmJp42kGGj7oqI
	 FgV59Nm+4xkF60zkfjLS5RQyTRuZADicAktea7M5anO2s9VQ2qkhYpSobmy2JMvOgJwe3
	 tgQHUNIDD8RXinojULTEhyBHY7uddWS1Rgx8bZah03VcnTwN266WqwEBSczAEMgVfjSvp
	 xQ3Wb4vuLp4nX6Y+J72ebhGCKpjPiF0dIU6rbqVzYAwW0NQ4NGB5efOuIcUcO1qKYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626255;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iEEcm+TA2h+/swYo8UR4ocn9OnFHOF8fYb6TkDd3CQM=;
	b=STy3UgA+xzYSkBLEDWyeBtTNZE8ahaZPf1i0wOKgfMN3qjWy65rprkK/I9faDfgTqe8z
	 YnDiL7+F/kRRA9nhlnjlcIgYenbsEogjI1eBqZns+QTDexN7MWxyC37jM/e2MclEvKIVK
	 813gG9VctX967XgH1d1nS19EP69e21jyz/C8cibc3eJIe6hol4cx5VvSMYY08dwqj4Vbp
	 kqZtUhuSB6cx3DsxG7ZnbVKx9C+aKUYooMHBbIOQKrMAQGHUOUvHzax+ZypUTOx+RJnMI
	 cv3VNHcE0QXS7aT9kXTXfnUuiVvN5fHwI7gJ2I03t+ycxiBrkWfLeQe51L9MtTmXIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=clH4Fnyw;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62513606A682
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62513606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=clH4Fnyw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626247; bh=iEEcm+TA2h+/swYo8UR4ocn9OnFHOF8fYb6TkDd3CQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=clH4Fnywsx/fPD/IQigGx0QpPOHFWweBYzoa7e3RKAhu+Jf8SjC79xHUGM8o796OK
	 OLY5xzjTjtPbzO+xPV4d0rB64YVQ8lZ0dpN/y2EN+MOazaQI/uhvj/4AaE7zVvjf8k
	 qrJXxTcHvs1zVTFrRnx1qM8W8IFURKoXqZvKkNfk=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 60291884; Wed, 30 Dec 2026 18:24:02 +0800
X-QQ-mid: xmsmtpt1798626245t7nei8fy1
Message-ID: <tencent_4C1848999472E18A4A5652C95AD4B8E20F09@qq.com>
X-QQ-XMAILINFO: MQAOa38Yz/8/4BzKKn5wX7C2O33/5sNxT76ssO6qffUZsS+tS/7wqwKtldD3CC
	 zAqexJ8iIsK6ZKzeXSboKKNrNrJtibuzE4bSCJKIcxnSMontnp7S/Rw83S/MQnPwGnm6UGyeqPQv
	 xLlJb/Tad+qaMuMRTtt/U0VS6YpJFUqjLAkASsJ3fnvBs4y5x3gXaYqZZ6CKVj5OLkK31NM68bhR
	 Ft6Ty4wDKIRCXPp2I87qNNcualhQj+jk6j2knroO1DAW+fht3lKCvCnb47UqVcMR8OxSCjS9ut7j
	 ooa+iFEzisEopjLte4G/9VJs07KmMWmKmgnEQwzKlqxJv1pzVMXCjp/XhFHwwC2j6YkQgO8kVbMO
	 pb+UoqNFNRYJM9zu97S3esjHE+Pj9lkLgeelgUNYtjWn+mCsnk5Xqd9JvTKRR/G9OyTH7wyA7d9P
	 DxjL7YKPd0zL/AUq2SZkh5hO078vB/NZmnobvBAjaXiwUZxTZyOSecgauXWvZXo0xlXlmhRnZtru
	 8W35mZb2WkuW6uA9mE6uFEAg6WDNZWRlEqz4eER0slgGSC3K8HcvQb/g6HEZqsgRvSv0FmoDdWpo
	 nDQj1sOam4Vs686u0k21qWW433uOyDKOGGqrnkyQeXe6oIs9LvoEcbe4RzlrJ5+4sWe4qA4nAaVU
	 MPY2ZhUPwNzjWTXeqItuv7sfePHUv3ubFeC4GFK/ibuTXap9JJlLwZEW5cwK9cJWNb6g7he0rNrc
	 E80ebDzXogCGdBA+oXYeepXuYnnYcKxPJ+N2qUggRbCzoo2LN+51gnhlAIqthsbQUjTbGeXrJOhr
	 IiIFmc39allrTD2FfJlIKqOkFzQKBr5t9IdRyq5ugdUMPtYgR1OCbsKWvtZEEnMLv/iMIhFkcTwU
	 Hm39E1fo9uA9XqzHOVBF64vPprPncJMPNovVriB/kum6PXAzrM93ajpnYNGTVJY/fr87JnJeJ3O+
	 vDXBY8v0DeXbk/v4F+ZPnUcBDHZ2bkbPf8sTISvAE9CisMrvhbHwNirb/eDHRq3P6GXpxbBr6uYR
	 T9irHhKgei4/c31FseHrVQ0edC0iGvyktM5MgA8vr5sMYF8Z3y7BRY8suqjwZ2GS30oy0ctg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v2 2/3] iio: chemical: sgp40: use BIT() macro
Date: Wed, 30 Dec 2026 18:24:01 +0800
X-OQ-MSGID: <20261230102402.147121-3-2653430692@qq.com>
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

Replace open-coded (1 << ...) shifts with BIT() for clarity.

No functional change.

Signed-off-by: Congqiang Gao <2653430692@qq.com>
---
 drivers/iio/chemical/sgp40.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index 356ab207304e..9c50196c96ff 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -111,7 +111,7 @@ static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 	int i;
 
 	if (exp == 0)
-		return 1 << power;
+		return BIT(power);
 	else if (exp < 0) {
 		sign = -1;
 		exp *= -1;
@@ -121,7 +121,7 @@ static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 	x = exp;
 	xp = 1;
 	factorial = 1;
-	y = 1 << power;
+	y = BIT(power);
 	divider = 0;
 
 	for (i = 1; i <= rounds; i++) {
@@ -137,7 +137,7 @@ static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 	}
 
 	if (sign == -1)
-		return (1 << (power * 2)) / y;
+		return BIT(power * 2) / y;
 	else
 		return y;
 }
@@ -154,7 +154,7 @@ static int sgp40_calc_voc(struct sgp40_data *data, u16 resistance_raw, int *voc)
 
 	/* voc = 500 / (1 + e^x) */
 	exp = sgp40_exp(x, SGP40_CALC_POWER, 18);
-	*voc = 500 * ((1 << (SGP40_CALC_POWER * 2)) / ((1<<SGP40_CALC_POWER) + exp));
+	*voc = 500 * (BIT(SGP40_CALC_POWER * 2) / (BIT(SGP40_CALC_POWER) + exp));
 
 	dev_dbg(data->dev, "raw: %d res_calibbias: %d x: %d exp: %d voc: %d\n",
 				resistance_raw, data->res_calibbias, x, exp, *voc);
@@ -252,13 +252,13 @@ static int sgp40_read_raw(struct iio_dev *indio_dev,
 		if (ret)
 			return ret;
 
-		*val = voc / (1 << SGP40_CALC_POWER);
+		*val = voc / BIT(SGP40_CALC_POWER);
 		/*
 		 * calculation should fit into integer, where:
 		 * voc <= (500 * 2^SGP40_CALC_POWER) = 8192000
 		 * (with SGP40_CALC_POWER = 14)
 		 */
-		*val2 = ((voc % (1 << SGP40_CALC_POWER)) * 244) / (1 << (SGP40_CALC_POWER - 12));
+		*val2 = ((voc % BIT(SGP40_CALC_POWER)) * 244) / BIT(SGP40_CALC_POWER - 12);
 		dev_dbg(data->dev, "voc: %d val: %d.%06d\n", voc, *val, *val2);
 		return IIO_VAL_INT_PLUS_MICRO;
 	case IIO_CHAN_INFO_CALIBBIAS:
-- 
2.34.1

