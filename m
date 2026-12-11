Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987671;
	b=1jgcQ0ypCp65AfYxq1hEuFqeSOleF2Mw6HJhsbOWGZhbClzTz8982u8dBxvffuLHNcOu
	 +E7SK2S2uZolafp2xoW5sg5VuEgIq2J9lE/rmMLb4yxv64ajvuzO/xiZFq8iqimwQWa1P
	 ba+QsLfffRh4yagsBVhxVV69CGVbThRIxsHGgrJyELuH0d7L1jkG4kybEHySY5Ex/SNw1
	 hNVJ1n93puQzlW7DRsfmKkJUrDHzgVO5YHS9BUHWgxA8yI4WK1PzdYdkxtPFgXshD2G02
	 euV0B7U+b4l4LFwZJ8WCiSRruIwfGrMtfqnhYO0eunMhEVORXNoEOuoxifZi9PQP+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987671;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gwFYiAGnLD8W82nE3V1pA1xcH//fsplf5nbXVzTBZug=;
	b=QT9zcnHgpgM3xIaSByIyJau+qRZ7mgeOcxtrM9/ZKwxL3FC6apW8Yjd9Y3ZcdZyzMAo3
	 4UL5OpHQ1QtjlLmeym1pAPlZSQUSlRUCVK7Ak/RVhkrvDs8OZWDKhMQ0y6F2WJLWc9Ijd
	 TbHg+TrE4p4DmutY8EbH4YYJT/RguRj2RPiMKD34NBYUrg/xikM72YFuXwhUEnp95FY/u
	 1tQCnlcpKMZa6nukK+gow58/Evyal97wOsY1P5E7XrxkFe6EdzHFdYjLYr9C3RUkG3rHL
	 cO7GI4hFbYAlK1ozNMk0LZECvdNT7XsBv6MMiqoFjgFA8tFJd9PKfViIWykp1d5FArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iBIdL3BE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=BmMPD21f;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E27606A31D;
	Fri, 11 Dec 2026 11:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iBIdL3BE;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=BmMPD21f
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nZwG3476747;
	Fri, 11 Dec 2026 06:14:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=gwFYiAGnLD8W82nE3V1pA1xcH//fsplf5nbXVzTBZug=; b=iBIdL3B
	E8HCmnsKQ4IoH1yOKlwSSrv1woyrfN42+n6Wby6ImDAf8VsKTrRstzaS1uXiTKcB
	6l3N16fXn72lWrUoQxqe5F0rhWfA2FtP+3jgruvQNaGFGTYxRQoWI3J85Rii/Tem
	ERvbfB7oOGfSLY7WABuTDM8EOdM8gFlxD3xZdYWb9kKEMeCXuSL81ssgKb568D93
	DgykuBLdOEzjlZB7u92Vn2NV3sji9b4wBffI1dJctxkC4ptxGqSvREgIsTYs92mm
	cS3gcynpa0+0lshOhyUZ4Djt5tlykr5XZvwkVOwn7ErLdHikAqpw2MU54TrP1+Wi
	FGQiKZ676CNs43w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=gwFYi
	AGnLD8W82nE3V1pA1xcH//fsplf5nbXVzTBZug=; b=BmMPD21fzQS5NQ+sgLbem
	1A4gGR1To8YwP4dv/FWRh4YJfeaYhdAcVI+itf1jLI1eDTi3hrOly2w5D4+lpnim
	JSVRGutFV6e6FVQVdY8byIEKwJD0SCm8hXxIArXenrZLlgvKbpLdZne8PPBPRtt1
	N2cF89i+/SDSq0FVq9Ddphx0ODg8+hmi1Q8E8sJORBAzn4CrGiItgKp2hgpy03hd
	vaqQV/xao2IZnB8CnTBhdOBcqiNmj4vyu073+awEY22HLyckrGfkP6vvro4X0TIK
	J330KcCasG5sdq+ShcaotK5BU8Zd57cnv27tJlwHt+HXVAJr3pIFPJmLW5gdgSxK
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jg86c1xv2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:14:27 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BBBEQN3056364
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 06:14:26 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 06:14:26 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 11 Dec 2026 06:14:26 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BBBEA8p032674;
	Fri, 11 Dec 2026 06:14:20 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH 1/2] iio: adc: max40080: sign-extend the voltage reading
Date: Fri, 11 Dec 2026 13:14:02 +0200
Message-ID: <20261211111403.442252-2-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211111403.442252-1-stefan.popa@analog.com>
References: <20261211111403.442252-1-stefan.popa@analog.com>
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
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX41a+WHqLnCK2
 clWHHLBmKHGcX0va2L3pZnK4tBo4LZ2Ii1OklUEE7VO/+rYtFtBHlwiYycirGQfMH/KA5cSxb0j
 RB7jRMnBm48fkYGYJZ/IboWzXT8pv63RDqHERGwF3cI6EHpd4Y3wCwqD0rOsEJVhpXmAaNApx79
 vYK9On0CNqKT1I+QQx0PtK/xhLMbfdSTPv8u5pyiwYl/ri6Ov1tzYL/FsFMzoOhmn9dLvKK9YpO
 NpUM8UZu01n3dfA76C+tjmarjbjkRP5l5JIgVB4dP4FtDBKkjZSGOKPEQQLzDVGDDsevG3GMs0n
 MKaeqV55TW9IsqnMnMcD1rvGS6yPnnmAf0lMJ9PbjVvm77IeM1DDc3tT35wgm1c6pxLWQ7cUSAS
 I/5g59lPOm1hzM0wTdwZpwfe/iySBI7ZSeDHwrun9DLfqco82u3el6nN/mpOMk0q9fEFSkfs+8s
 TJ8KTzoYY/Uloh6rvWg==
X-Proofpoint-ORIG-GUID: U8qpNroz-DfS_YDxSO0THLB-m8a6BAfY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX3ctlIRjTBQN9
 U11g3aBIaYEU1WDJQiuPrOEjVvpli/q7QNVzVAoAgYk+gx8f48aGXVN4KpjFTPhH5BjxSrBUL/K
 acrwO6pxA3T/j0Sc84lwP7ByOQvlyLkUwhgTFWkSxbquy12dncL+
X-Authority-Analysis: v=2.4 cv=fqdJ914f c=1 sm=1 tr=0 ts=6b1bdb13 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8 a=NdlHt6nN7mjZ96n_UPwA:9
X-Proofpoint-GUID: U8qpNroz-DfS_YDxSO0THLB-m8a6BAfY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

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
---
 drivers/iio/adc/max40080.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
index c6946eb6ff5b..21a282a7508c 100644
--- a/drivers/iio/adc/max40080.c
+++ b/drivers/iio/adc/max40080.c
@@ -38,7 +38,9 @@
 /* Current is a 13-bit two's-complement value (magnitude + sign bit). */
 #define  MAX40080_IV_I_MSK		GENMASK(12, 0)
 #define  MAX40080_IV_I_SIGN_BIT		12
-#define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
+/* So is the voltage: a 12-bit magnitude and its sign bit. */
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

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

