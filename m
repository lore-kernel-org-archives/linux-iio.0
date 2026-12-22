Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925964;
	b=RL+PyH8y9zZjRtKlmUgdDpZSxjt2P31Wm+Cqmp8z3EDdg99na1E94CHN20NsYnvebskF
	 uFoN8oeDlil4UzzNGOVWYGlaC5LqU8L02OMW0vqiAK3TW5bRh3Qw9wjBjCUcKZdck3re1
	 d1fxL4z25sUPBh3W2agDZJe8mUUQT4JerpH++lgB+xXcJneYRKtu68gk5GIZzI/o6Uf0r
	 8gm3sA7dU0quBKoJWQr9JE123XSvO1PJbjtZunQoNlKYXJkViraEdkWkZIfcqUwAmNC3t
	 idW0KhC+mY85fZrPMk2Iz/jzZGgjx48yAv+/ngXhKFg/KTMh1nLJy9TxvPiD6Ahc6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925964;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8OqyKFpsi3vniAf51abnHK0E10LQJPstheIbO5SWbng=;
	b=t3KNCwasLiEpNgrF38p5ThjiDpqJYZuzryLfOt24kf7s35u/1azDc6UHAz7uwGofmbOq
	 1mFjtLvJYpNfxXHxWcGRuVkjTErHqx/YTpRcx2InOkcymN/Lq7uukvxxokm3LKFGtK5xk
	 xlL8f1mRMDAZJiRhZZM+1Ld/hG/GCINMJsY/w3+pmcEeJ3lQnN/0f7fo4U9XFR6EL3iAx
	 JBdTHKqkM6xq0uWhR3I1qw+JxqxQDbJCTdhFGu/erA8J9L1R0VuLKG9JLYJhrjDtvwIKm
	 b8i7xuvwAYUXDi1KtAVlYDKvKzn6Xbaf3RxT2dT08md6FKnZOJ2YifU4R3+i8piZ4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QzSmERXh;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=nEQvpl7a;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C52606A33B;
	Tue, 22 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C52606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QzSmERXh;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=nEQvpl7a
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Toqb078697;
	Tue, 22 Dec 2026 02:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=8OqyKFpsi3vniAf51abnHK0E10LQJPstheIbO5SWbng=; b=QzSmERX
	hoEdt9cn1ABxwDd3IkhZr5x9diY2ISa0SKiTc6yujB/xeYZXCL6MiZ6q+8Cm7dH5
	GghDijrbtrVIAiO9Gd15WQ7cXC3lKk1nN6yCtuu+u6hyr9axACQWe2Ph7xsrb/B8
	R2ssZaLidj5v0SzH0vTRHnpQ1aWy89eIQWXg7Z2aVRnVopOLU4C7ONYo74hH7pXp
	kZ4OHo8qcBKrjPLxSrFhS9FdwOHwMojBgXeU4xVUAB17koJBHlwi71CBKwr6NcDf
	JMfRVIUv4mv6w4zZ4OYTnxemoICXtlmF5oyAItnYyTleqkIORJweWLnFCc7xAQIf
	MMXDtVLydYt5Dwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=8OqyK
	Fpsi3vniAf51abnHK0E10LQJPstheIbO5SWbng=; b=nEQvpl7aFUqTVn9ptQ6P0
	U+G24RVryoyfjO/DRSkWjBiuQhUu5TCiBQ5mXkIsco1yvgI7dxKPSLZHgNOp5/Sp
	32XkvAIHvkfZgEcTQh8htQXwSA3HizeZQH0Bjy2sAEN8hoZNL6vZ5lmcMVVtpaq2
	5zBO1a/7W90CTRYY3jMzJvTeFrdHLJGX70jL2w7mQFS+0v8aRZs2EE8N8UAfvuCT
	cF8acoS+9EXzBfeRNs6su9kkF4nDNin1rk6DUPsBm4YQDnjKxGbPl5Qklna+rrap
	tnhYe1DF8I6PnGBkUzFzm4UNzChUti12LE8OIvg/7beiwZo1wJpNqRUZxumfcRkr
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94jjhrd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 02:52:41 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BM7qetA019645
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 02:52:40 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 02:52:40 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 02:52:40 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BM7qS1H031798;
	Tue, 22 Dec 2026 02:52:34 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH v2 1/2] iio: adc: max40080: sign-extend the voltage reading
Date: Tue, 22 Dec 2026 09:52:19 +0200
Message-ID: <20261222075220.294452-2-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222075220.294452-1-stefan.popa@analog.com>
References: <20261222075220.294452-1-stefan.popa@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: 2kE8Tiq6S3ChYE6WVRmsWoopwSmu0mBn
X-Proofpoint-ORIG-GUID: 2kE8Tiq6S3ChYE6WVRmsWoopwSmu0mBn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX+tQ+ARND350l
 r0DCCJK1Msbq2C0T0n6h/53eqF9Nc2SuoyArWAyA6SQ9Y1nsMF+VEdc7VKgkaPz4LvONBmUYU/E
 uc545PXc53ZGOmGOzK550bxYISrmRtvk4j6Ubt/Zh3ES754BpugJoYyOihW2SNEWch7HgSKUG7u
 QRcEFvlAciHmGmK4zhGb5O4muf95ZN+gwJwvY4ww3Wes0PwfFTbvCsACQWzhuc4e0KHoABQ/XI2
 Etg+dMSIL6rMQ/t9Spwf6JOsPSAt9bD/qHhRVf7CVEit+3zGzp0oyP2Ti7JL62N8ogqOcbGKdyl
 J1wMLMu/vk6R8NDPKKiolR75q0sE+Zsu6s98TWYT1K3XWi01fm5uQP3y4uwydtAlvk2JSKdO7Eq
 niVqZGaWB2pHGABZ9pTn0Sq5+B3z1bVWPGHIaQkwjFWp6FN4salMo4O8/PCyFdhBh9p7h1xxNvV
 +V+iKmPKXdRcqUCjDMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX7WcKbPz9akYf
 F+XDaWxTa+SXrnTdEnBpo9Qu8iCCNF2uXHEg8AJW3Y9xnH8jucGY0z0tuqkVqUBJ1LREn3uep9d
 7TmXQa72qZ/GkbO/qB5o73pNzPhHgGemUZPKtKacKJZ+ZrNoMMMt
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b2a2c49 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=NdlHt6nN7mjZ96n_UPwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

The voltage in the current/voltage word is two's complement with its
sign in bit 28, like the current. The driver only takes the 12
magnitude bits, so a slightly negative reading, which the offset and
the noise give when the monitored rail is at 0 V, is reported as a code
near 4095, about 37.5 V.

With the rail off, 60 consecutive readings gave the codes 0 to 4 and
4091 to 4095 and nothing in between. With this change the same input
reads -6 to 6.

Take the sign bit into account.

Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
Signed-off-by: Stefan Popa <stefan.popa@analog.com>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
---
Changes in v2:
- Use the same wording for the comments on the current and the voltage
  fields (Andy).
- Add Nuno's Reviewed-by.

 drivers/iio/adc/max40080.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
index c6946eb6ff5b..932c20b0cd0a 100644
--- a/drivers/iio/adc/max40080.c
+++ b/drivers/iio/adc/max40080.c
@@ -38,7 +38,9 @@
 /* Current is a 13-bit two's-complement value (magnitude + sign bit). */
 #define  MAX40080_IV_I_MSK		GENMASK(12, 0)
 #define  MAX40080_IV_I_SIGN_BIT		12
-#define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
+/* Voltage is a 13-bit two's-complement value (magnitude + sign bit). */
+#define  MAX40080_IV_V_MSK		GENMASK(28, 16)
+#define  MAX40080_IV_V_SIGN_BIT		12
 #define  MAX40080_IV_VALID_MSK		BIT(31)
 
 /* CFG.mode field values. */
@@ -199,7 +201,12 @@ static int max40080_get_voltage(struct max40080_state *st, int *val)
 	if (ret)
 		return ret;
 
-	*val = FIELD_GET(MAX40080_IV_V_MAG_MSK, iv);
+	/*
+	 * The voltage is two's complement like the current. With the input
+	 * near 0 V the offset and the noise give small negative codes.
+	 */
+	*val = sign_extend32(FIELD_GET(MAX40080_IV_V_MSK, iv),
+			     MAX40080_IV_V_SIGN_BIT);
 
 	return 0;
 }
-- 
2.53.0

