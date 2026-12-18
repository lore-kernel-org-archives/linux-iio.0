Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606699;
	b=qybdUUJ/aDUyfjG/3FC/mNGhSsr/KtomCMEYplPJOqMTLgqMjcXX28oD5IsYGnZ5S0sX
	 J7ASv9Dkifx3HyY41XwBMpTK3t5zAe1JRIysqsh0JvWkp8Ufr61dMfAxUBijuzDiGL048
	 vjowtf98fmealb5wFOavJ4kXG7SoI7rDqJD25MCuV2RjDY6jF7XbUs86U44M1MMWwCwjV
	 SahvLjsIkAb5JPbkj3eLMgY48EU4+qEqgkUrhu7QZ3oUBVEz5If6QnkCdBkh+1wshEmPP
	 g3gcl2xQfgG8eAJPEUjLhZUaZEO7azrdOBJSYyB/btDYhvsAdZ/ZZqptrlkodkrwQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606699;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hts92VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=;
	b=dB3sd4Xc5OwnzoI0FV2SnOru+SWkdsCjhbhejmKLiK0zYRTFjRl5Q5QgO38h84R0xILx
	 Rup3KLQQFkGWclGSY+tSuB8n+oKCDwPiP2EPP82uBCQAtOaNhej2eqiq7vF0CRT0iaLcC
	 w+ji9RulUvvFIDf9Xuv26XoNbd6tic6ud2ArlvI9+jRI7sL0H20dVntyIa5sFTGlh/lo8
	 x4O+pi/gkmLqIDGMAnHpmy+W0T9O9bJ7/QAK/q4Ti+THeE3tuNeV3ZWwPlyz8JSwrAdFy
	 ymsBcW/9VzzysEFn81kAnKP3rs7LsatprwnVgfx+nbRcf5G4C7Da59YOiXByoS7BIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TDEU4Ddc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="mfygAS/B";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCAB60A2612;
	Fri, 18 Dec 2026 15:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCAB60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TDEU4Ddc;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mfygAS/B
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfcFx3322544;
	Fri, 18 Dec 2026 10:11:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=hts92VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=; b=TDEU4Dd
	csraDThvDMvsVoTZ+FY7K1DnS8/GOcgpfcPDojyN9fiW34gAMmMkbqyGlY0PQZ97
	hUJcigOqFogcNvPd6BLKyfD9Mea3M0WEotKuaRatxWw+qDRTux6hgrpjd5QZk9AE
	SZO3nN3lvfgf2kymc9ZcrWrON3VUP1OPLGvPx3gdWQvXflytMHeAPZyyagpge5oM
	wvqPJKSVVvUoGobUZ7MYKxe6Qc10hQaI3JWXSPT1DqVXiK2V8vo086kcoFRZK1Td
	TmsaFJBD5p7Ig145mD8H5CE0wADuWQEhLp7R+aolifjpPSe7IEK6Vaedld7ZXmZG
	nDqkhX/Jn63SO9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=hts92
	VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=; b=mfygAS/BDavlFC4vnExS+
	bI3QPXwAg9R1wVkINl8qlOGogtBR34jU+0KJEkw+BSY394SK+0/GEnN3rrqb5Bj7
	N6EnIoQzjZGZaikJf0P4jQm2haWdo86QQXCSm9O34HyEmG3VXChlgEZVGPBLHYLT
	oL8KYZ21QQiJdCQaFp5VXfKqkmv9F9PsPYxJvtG97B/wN644zgnWkE/UGFjif/2g
	CHZBxtM2N9ldO6Kom2tkQ2MEDqKkl5t+qEm58T8b6wGpkCdnosso4r/xl4F0YPqt
	5QlIjPkHpb4CrFPtUJK2joZ6ziusi+PLg/lTzEaXU2tahf5vDIYERqk6EKzU7Ol9
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2g62-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:11:13 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFBCXc032707
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:11:12 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:11:12 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:11:12 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFAwJH011076;
	Fri, 18 Dec 2026 10:11:00 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:22 +0100
Subject: [PATCH v3 02/21] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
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
Message-ID: <20261218-ad419x-release-v3-2-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria
 Cusco <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=3941;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=wejTM93wFXiTxIXpPsRfk3LGPq/gbymr1p+IZy7lgGU=;
 b=kX25A4Zanlg3jPTRlBnrqz18fqKspDOVc+j1K5DffLZS6DeaNTTu6TM3qfny8h+Fz1a+sjfdw
 B5/4Sc8Sd+yB4dziWl4rYKMh0d4hJzhgnkJgQVQGexbdC7tB9vXF3Y/
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX6VgIo7QbMpl2
 v/TqccTR5hVxvrcjfGyVf5u/KHNOJrfL26fe+nPZamNz1GrQVAClf46zH4dst6V+ldkq/EREfRT
 6vfLTTJ5/vQ9fGEFYl26wzxXghYyUKXXnAeqyDTT7XQR8VOW/L08
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d12 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=GBJdYiTSo_XtMmiNduIA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-GUID: qiKmN24D52fQIvP4o-2N1BF3TZFbcQ9u
X-Proofpoint-ORIG-GUID: qiKmN24D52fQIvP4o-2N1BF3TZFbcQ9u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX+iQmhb1rzUWj
 fr4yECCz26xfbpRPbLE+R3/gcm9u+o2tQDhR68gIWggKnMfvxzy0EpZOVWfaUP0S1PxRsLnnT5V
 Lr/qos5AvA73vkw8Oaq0mGw3EMwAi9gU1DoUtiF4bSnTr4OepM3UkhvolJg/q9EWnSWKDe8g8Hl
 uJGFLaU377uXfnpyCPf8jNxRTO1cQsxowtqvh6ryK872fdqbfdOnHbLIeAlHmiMaQNY6ACQ7DRg
 gIAQV0R0RRv0nWlqrxuE7DxpWvfd0dcKZk1NUw2HgnsjobH1JZ9bGxkjwHExgpQyJ1kAEtG9Tku
 8fJuMBT3fRw2o6UZOmVJqNg5BJAv9DLnzIIAgcLqL8j6IB75no/5txqbIdEdNQzLp2mjRApvhSo
 qGGva/Pq0zfndOsFUsR9RFpaTp5N0m8Blny5TK+nkxRjCO/u5egsJzV/ZpdCgpBEV2hasp/ccv+
 0oR6bz6VmK2KVqIUdjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
and AINM_N inputs just like diff-channels does, but they are not
constrained at all, so any number passes validation. Likewise, the
adi,excitation-pin properties accept codes 9 to 16, which
CURRENT_SOURCEn I_OUT_PIN marks reserved.

Apply the diff-channels constraints to single-channel and
common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
no DAC output on devices without an integrated DAC. Restrict the
excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 34 +++++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index ef5ca2ed8210..90ca4e39c216 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -153,6 +153,14 @@ allOf:
                 anyOf:
                   - maximum: 19
                   - minimum: 21
+            single-channel:
+              anyOf:
+                - maximum: 19
+                - minimum: 21
+            common-mode-channel:
+              anyOf:
+                - maximum: 19
+                - minimum: 21
 
   # Only AD4170-4 can be clocked by an external crystal. The other devices
   # have no XTAL1 and XTAL2 pins.
@@ -283,6 +291,20 @@ patternProperties:
           enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
                  26, 27, 28, 29]
 
+      single-channel:
+        description:
+          Positive input of a pseudo-differential channel. Uses the same input
+          numbers as diff-channels.
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
+               26, 27, 28, 29]
+
+      common-mode-channel:
+        description:
+          Negative input of a pseudo-differential channel. Uses the same input
+          numbers as diff-channels.
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25,
+               26, 27, 28, 29]
+
       adi,reference-select:
         description: |
           Select the reference source to use when converting on the
@@ -323,8 +345,7 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        minimum: 0
-        maximum: 20
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
         default: 0
 
       adi,excitation-pin-1:
@@ -332,8 +353,7 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        minimum: 0
-        maximum: 20
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
         default: 0
 
       adi,excitation-pin-2:
@@ -341,8 +361,7 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        minimum: 0
-        maximum: 20
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
         default: 0
 
       adi,excitation-pin-3:
@@ -350,8 +369,7 @@ patternProperties:
           Analog input to apply excitation current to while the channel
           is active.
         $ref: /schemas/types.yaml#/definitions/uint32
-        minimum: 0
-        maximum: 20
+        enum: [0, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19, 20]
         default: 0
 
       adi,excitation-current-0-microamp:

-- 
2.43.0

