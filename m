Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918185;
	b=4iunuS6Ri8eZP+IaPr9swMs54Fl3yzTFQyi1Svzfa08EnpTicWe2RKw9LKDihqbjSzS4
	 87BV4cgFIX2LNXA7NXf59IIZSyROm/iweZi8faZXBiA6Dx2k/9wjBA4PL71b3yfa16mMk
	 H6HY1veYqdPTNUoP+kbK7CkGVbz34f9UamPJhod37GgHf6D0BTUMZwGwelyaVycWsfpgB
	 tpBFDj2v9Yc8RIzSY7CARdm2rHUSJ0lSaBH4PopcTVl+3iAk8Y4aYucFCusk/1t2saSeT
	 BWqcbMIEBUweQc+f9AcoF3FeWSMR2UHpevhk4faulJ9sgTgalMdPkwnfsfR4su8q1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918185;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3dLZ5y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=;
	b=RYFA1U6TiQyY5IzLNJzFC+Oov2cxfIYSntKFg59Nu8Vsultjr3RTvRYCjPnBoHpGD7IY
	 Xn2twduhZFElBepiTjberDwCr+b014bV6Qo/PP6h/efFadKgzXsombHyXTSu00AiXfNJi
	 akjF9lNN8Z3tHwkx1ZWJ22eYXlKlWaYsiJC2a4UGO3hPHyd5Xe31QHNwKRV1u51mQBb1f
	 yMa4SivN1D31kzX4gRskwl2Sundg02uBz4Xl/IVvlsTJXRHV7NBKmszivJzrZs8oqRfzC
	 fwPVNitMfrYcGLK+xJIL4IzuvTfCLi6fTT5CltyJlRyKp945Qa0h997EcBnFdW5OE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fjx4Dy9N;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=IAM6zMwa;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7CA606A31A;
	Thu, 10 Dec 2026 15:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fjx4Dy9N;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=IAM6zMwa
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEnbhL071714;
	Thu, 10 Dec 2026 10:56:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=3dLZ5y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=; b=fjx4Dy9
	NPQebaV9i1rzm48QP9O1aRkYZYHkJlyn+xx+GnP9S/cCuqWgjZrRFJs8OYZ/22P7
	58huQzxy+Qbs9JF4FWfeqH8iNmntVNnH6oOfKYd5KFbctHe7hTBJ6PVUvId3aQv/
	aDrCC+h/vofAU5UTng2nlIYEG5dO+M82vlbjijYPULMaqJ2l3hSNcSXltNmNBOPK
	ffD+lW+ZQRYZigiqNHOAsOG43T8yvsvdqmS71/h354WunCGnVzn8vwGlfUs8uKga
	PXK5TJSDZjQantUQWSmLDJxfFkKxLAgCq1Y2VZUe6UiiIVG6nGzgfP/sHi5zy/A/
	5aGMOK6Qp+bdYkg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=3dLZ5
	y9iZVN2pyz5vZtMVuaaeMLUIiokgNiLyjZSNR8=; b=IAM6zMwax8RFj3ovKX2wd
	AEg6Q6Qe2Ts5H33MA5sbqu9OGKshjnaOzfGpJzwTf7HdhX2W4wS7HqfhQoETeexK
	n3oSYEj1WyaIeTJeLjgzmQ3huAlzDvkfoFBCXAhDxX0YGGQYh8mQRmcAgsPzoskj
	5J7Tvzc6hfA/wsGA9SmB8ZjfFPIy2Sj6Ww8un152bOaMuJvLD2cnalj54Opg0BiV
	Lnbudr3FxzAuiMV3ACeJeZnRGhictJt7brCr/hFVV4jwFwVSTAF4/GXYNCyZqL0Q
	jb/wo7t+ClHICc8CKBvxsYmiowxyIz4X9rMt/0REHNTBHg0naGLNbseYGrLJKeI7
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje89-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:56:21 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFuKwB044376
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:56:20 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:56:20 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:56:19 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:56:19 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFu6WZ014095;
	Thu, 10 Dec 2026 10:56:08 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:26 +0100
Subject: [PATCH v2 14/18] iio: adc: ad4170-4: Require equal chopped
 excitation currents
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-ad419x-release-v2-14-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=3388;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=vz58wztwjKwN2ESoZO8wgigRuz6OIi3zInbrs3Gy6K8=;
 b=mzU1Rpmk4b4i72y1bxcQBJ6DUQIruwZtWjHlewyyEr2zoRvP+KbUX3xCYVA8pvNpFE+L4HxW1
 dJHG0kzJ760CSSuYnzP+wGR8T3NgPxfDZ2MA3N8Dx+h7doyGDw4pKbE
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: GPbEedW05FBrVe4MbVbdTt5tGsQB4H0_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXzhEL7a7/Vglq
 BOzxfiHkPy1Fmqpuqz4Nn6uXZb48s2mliMkL2Oddi27yK+aykmgEqKVT38Hr033iG8bBr6jKq8v
 PzxfjWRgUl/ZOaepzs8HZOaxg6hgOKrsBPHk9PfTJlCUeYHQtJT02a7dIn51bLekmbsN+jFAL5X
 xCDBERzSEMdwHyBVpcmNrFUNBfF4JbXz0Kea3uBSiFXihExXYJa4Oo9500dFkedC61p2raKjF1a
 cIFTZUk7bjqhNUmLXd/V6Tt1PueYSbwuoQZdxOAvTaMASJM//TFDR673+zRyKX/ZQTreWWFwbN4
 j1d2WgjmvIWi/RIG3yb7Vx5XMz3SvboH7wj6E5WUivNMUGIjCtxaJHmizN4ZsSszSWbgEw2jls6
 UasD3Tm3vBpYQG+U+DdwAtQ3FqzXapSt5nv+ffFaKBjOI9X5LKNdPSvJ/ja2wd1AIHveCT6wNhH
 9N/0qufD3hr/G5p1z+A==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acba5 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=xf-yDyeQHVmS4GpfMt0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX2qtX14sIcQpo
 //9OuByhkqop9j1PkelrTrImQJp5HK+II99gLF0Jz7CsWgRLMChXBLHgF7FK14auWn5N3xT6q0L
 P4PvMKprQWsAkPSWGQwvQfH+GpZ4PwyDDKgeja2I7frOTDAfg+Ks
X-Proofpoint-ORIG-GUID: GPbEedW05FBrVe4MbVbdTt5tGsQB4H0_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

Excitation current chopping periodically swaps the output pins of a
pair of current sources, which the datasheets state requires both
currents to have the same value. The driver enables chopping without
checking the currents, so a pair with an omitted, zero, or different
current is accepted and chopped. It also accepts three excitation
sources, of which only the first pair can be chopped.

Reject current chopping unless it uses two or four excitation sources
and both currents of each chopped pair are nonzero and equal.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index bd4f70cbf7cc..803084723e35 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -1933,9 +1933,24 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 				    unsigned int *exc_curs, int num_exc_pins,
 				    bool ac_excited)
 {
+	struct device *dev = &st->spi->dev;
 	unsigned int exc_cur_pair, i, j;
 	int ret;
 
+	if (ac_excited) {
+		if ((num_exc_pins != 2 && num_exc_pins != 4) ||
+		    num_exc_pins > st->chip->num_current_src)
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid excitation pin count for current chopping: %d\n",
+					     num_exc_pins);
+
+		/* Chopped excitation currents are swapped in pairs of equal value. */
+		for (i = 0; i < num_exc_pins; i += 2)
+			if (!exc_curs[i] || exc_curs[i] != exc_curs[i + 1])
+				return dev_err_probe(dev, -EINVAL,
+						     "Chopped excitation currents must be equal and nonzero\n");
+	}
+
 	for (i = 0; i < num_exc_pins; i++) {
 		unsigned int exc_cur = exc_curs[i];
 		unsigned int pin = exc_pins[i];
@@ -1946,7 +1961,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 				break;
 
 		if (j == st->chip->num_current_src)
-			return dev_err_probe(&st->spi->dev, -EINVAL,
+			return dev_err_probe(dev, -EINVAL,
 					     "Too many excitation current sources\n");
 
 		current_src |= FIELD_PREP(AD4170_CURRENT_SRC_I_OUT_PIN_MSK, pin);
@@ -1961,11 +1976,6 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 	if (!ac_excited)
 		return 0;
 
-	if (num_exc_pins < 2)
-		return dev_err_probe(&st->spi->dev, -EINVAL,
-			"Current chopping requested but only one pin provided: %u\n",
-			exc_pins[0]);
-
 	/*
 	 * Two use cases to handle here:
 	 * - 2 pairs of excitation currents;
@@ -1974,7 +1984,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 	if (num_exc_pins == 4) {
 		for (i = 0; i < AD4170_NUM_CURRENT_SRC; i++)
 			if (st->cur_src_pins[i] != exc_pins[i])
-				return dev_err_probe(&st->spi->dev, -EINVAL,
+				return dev_err_probe(dev, -EINVAL,
 						     "Unable to use 4 exc pins\n");
 	} else {
 		/*
@@ -1989,7 +1999,7 @@ static int ad4170_setup_current_src(struct ad4170_state *st,
 
 		if (st->cur_src_pins[i] != exc_pins[0] ||
 		    st->cur_src_pins[i + 1] != exc_pins[1])
-			return dev_err_probe(&st->spi->dev, -EINVAL,
+			return dev_err_probe(dev, -EINVAL,
 					     "Failed to setup current chopping\n");
 
 		st->cur_src_pins[i] = exc_pins[0];

-- 
2.43.0

