Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918014;
	b=mwV6GDs0mGH4Chtur/QbmZLciTKPKteU19JiN/HEQl+rUuTdaAZoM3vcJKUGEI5xSPZu
	 Os0MhR5TKlXZiQiEW9eRfFm/Vh4Aq37yZur/L7bLxlKQ/I8AxvwuuuK2QPaDHhYXnITPt
	 a/NjVlfKoEuj/19yeYCMhVrCKz6wzrr3BMe5yinn6dMiN21j/2EJ4t4l5cyOeW03AVbmc
	 +xDtzuMIwSa0xKoZHe7SOMN6v8U5caAjlEfSwwOL0UUBLoTpPlAEfAbvYA6cbNTgUBHAS
	 EnMEUKlpo0WpwTr5gH//phZGLngmfMN+E6UWzrdnq7afBjNg0f212HVNJBAweYVl31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918014;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hts92VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=;
	b=yIGWG8z2jxtfE7xZ6PTfZxoiTn03TUy7/M5VPek2s4sclyF/ygB6/BW+DkEZu5DcSAw/
	 di9MlqC1u7Dz/is385LdCV+rjN752DU+yuPdENDgZIFwCTQRwmgE0z6c5fmdcVmFOhn0O
	 +CfPjHkKU+BAtoozv4pPDzKq2q7vSVZj51vaDAp/6ESugKE7D4MicaVDiJcx+9+Xx+NkW
	 1r0dsWbVsMzM9GMQ+uyO3sIddlsTYzZOU2MvZSWqpgMRlqaQ6WMd82+JtGH/slUkfNgyt
	 kGJX40xk4xw+Xv7kOBz2fJSXZnDTSbVUWVlJqioDZrEFKm8y1TnPdwtilreYqHYPFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=lVTkwle1;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SJ4uIpbL;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B30E606A331;
	Thu, 10 Dec 2026 15:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B30E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=lVTkwle1;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SJ4uIpbL
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEL78J2112125;
	Thu, 10 Dec 2026 10:53:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=hts92VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=; b=lVTkwle
	1MY47Kvfvi4BE5MdmerRMoi4km4omAb4KlV1Yzc3D7JTNTG7+QiskhRQ6+Ad45uk
	tJ5fJ9DOpvHxqMuY6GUXSXI91Idr4iAr5ysO9o/535/vIZs5+yZemTJV2NN5X7Qh
	7bRf/+f+x9yH1zHjeH7R+KZgKWDzm3rmJGe4jdt1n8HXKrS343+MTAmb442UNWEf
	e3fyB+Ldqylspu41ayhgx14Z/7s7Ep/uMg6F4VVKKJCRpv1HdCVXlrYmBAE2m/8I
	4GAWCHrqy7r4WCFudr3C2Hs77+VYan8l53G74EqsSJe3JlH62fJ5Re1FTlr24YCv
	zeGBfm3IHkb+e+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=hts92
	VuxtQeJ/ooV0qVGqOjMdjYlpF9CCdf45xYvB3o=; b=SJ4uIpbLMbp4hJv0xwY2w
	miX1am/61sf6Nx0vjKgym3F7pTmk7/QH+lp4Qn/O3RdwEztTAO5oz0rLGUYSwhff
	XUhlw1dytxlRurJ01T2LMITVkQ2r0VmVN7HgHXww7l6/iuIw51T0a6GMOAJPnlx3
	MObg+rpsHjd1b6nN9gg8Fi9jFZ/JBlCz0QSLRzXovGScWdSN6SJarsB9Bw+l9DZV
	bJr6IaJULUc75auXItRt6VP64zEmfBtPKT3UFoLc5l5vGwNqyG1VdrXKhysAt+sg
	i5k/qOUba5vHl9mrIiP2FVRXOFmbGCONL9rzFs/6kjI6oAs7nslFMnmjs+VIKat0
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6ke2n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:53:30 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFrTnO044161
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:53:29 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:29 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:28 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:53:28 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFrFYF013996;
	Thu, 10 Dec 2026 10:53:18 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:14 +0100
Subject: [PATCH v2 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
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
Message-ID: <20261210-ad419x-release-v2-2-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=3941;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=wejTM93wFXiTxIXpPsRfk3LGPq/gbymr1p+IZy7lgGU=;
 b=AANFztzIPTFjtI5b2MpnW7P3xDGjbA7Kn4Tg9XQm5OMaGwxlGlyFHtO2TBrSxAzJVRh2rSEo8
 5qsk28/AZxkDKzR5JJJXgit5m4saVMU2aGIlKWN+eBGE+HSJ3CDYick
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX4dLNrQeCpwUv
 yfYUYJopXpBt8cYSgHQNFn1x7tB4PiFg6eKTKHPEYy9xmWaYAw0pLtkKHjUqZfxZEjoRoMeeqMN
 oWQJWpOHKxwUPe+JMOFLXUMc52isHsyy4SH3ZB+Yna+s/+GSovrzSazRkQU4YID58z3/2weM7lR
 t5pjBqD2X3oaQi9UDGioqWMJKiTWmIK2iAmWCnF1NCPkorwKGoCr03sQya1fa7oF7lrHGn89vz8
 n23K8pTzcJTsUomGHn/z7RhKqh5wm/CZGGhGGua8EOCQqWw+dzGt770Ro5WWL8cT7mzsoYY+ruF
 AITREkDvQi/QCWltP1gVezIXGMThgVX87LjDT1FG5fPZzlwg6vmr/1fvU282KtBz/DmekWjFdp+
 /sESR23x0UcKRbN5yQh1K2arN4OJTgNCGVDvGl0/TXWW8jeygfJz/C9U81XCMe2CP5oxk/guqRr
 VXkQ1g5LyyktqfOPQkg==
X-Proofpoint-ORIG-GUID: i3shJfech0v6lbXIjtNWU2Xf3d0KNopI
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b1acafa cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=GBJdYiTSo_XtMmiNduIA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXwaKPG+qbTlm4
 VYSsQmgo0+MqxOFvWRV3TEVTTMyx9UmGeQXxMLHUU7mDAKC36Px0jPWoKWheFbNk3et1f42Qe/6
 UMA1rofbaqGnGSB19rKjzQ/F6Ju+EMRX5kjaP/0vt4Joe8EG+zrq
X-Proofpoint-GUID: i3shJfech0v6lbXIjtNWU2Xf3d0KNopI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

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

