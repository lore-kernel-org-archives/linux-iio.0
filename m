Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606719;
	b=izbHtDhc1CKYZNCGtcp2x7dCw4WLvU0rt1m8HNE/zt1xjMuRhaSIi20NprIZuZLtOomE
	 So2LPK/Oju7XkCfHfTIDxYbtCkAtc/FU8J27mGy2J8HQpsZzWpp31IoHEi88Fu3qey5j9
	 Hv4ErrpOp2I3NUjdl3MLBvhnpWD/KQ3jWlXD0ySjDfr44YI7hzVEceSpSbd+pmIChCsR7
	 1O54SD2byDlsGmDzdAhM6K5qz+4rHh/njy4jvuzVSr6wlqwx3YewZmAuMZ8VVApuml3dy
	 +k4aolsJN0U0+qQZFUjcvzgoFQSTI5w1O8zzcIPPtRt+AL+0Ywsr8w9Z1zoH5qUnsww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606719;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtE1jZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=;
	b=t1pNEWfMXUD9UrtPX2SDKrUi+AyKvdkZvsGUrC1O5ILiKRQ/X7V3qreI5tXtTw0P6cdA
	 Gk4rVvfr3en8BUfXOm4E/P2VqIXpG+IDsqWugzDW8tsxD2rxWXHGVJeDDn7Pd2KgBrkNg
	 2O0Lqk/tZXjd5Eg77f+mb23CC01NC2l8e3FnX2SiZzW/9tbsaxTp9e5hdncOkqv1n8tdx
	 deuklJoPIM8OEX9/Y9Y2cDRrzyt+E5QeQCX0pI3XvYFyPYk/rVRInBElU/R3eJmGWsJ3I
	 DmHPn8l0Mbk4s2yxRt13xEDZyqdYoOoe8gvF2HEUoj9aCEhqV0YTb4IBWf19Qy7RPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gPX49gEp;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fj8pwHiZ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEAA60A6F46;
	Fri, 18 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEAA60A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gPX49gEp;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fj8pwHiZ
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfeYn3322578;
	Fri, 18 Dec 2026 10:11:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=gtE1jZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=; b=gPX49gE
	pganRwKCkLpBWcEsWWDMuf6ZK/vhiAeXwN1P8Opqvr2OD5Teeo4Clo/GkQngF4mO
	47Xqwhe/QrtUTVwqUWBST4+51CNpdwlAtZM7qvEyOiIOpmXN+U3nU72Z/WNOGfzy
	r4hh2kOx4dIPeC5RJjq4cev67ZNuKBf4iL+vxdVb4k5Hvi3js9YLB217HCn0W1HS
	llpiml+Zb88cK/h1QXYhS+Lv2Uh8fymLuUztrZDI6a4yQqWqD53HJ74Qxf2Ig1LF
	7Dpq7d5muodBF+MPHDW669KI3Y3TJLca46l8+Z5yLQpYJyQYjY3eVqaak5M4tXYI
	eew3V4pSJR7dtqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=gtE1j
	ZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=; b=fj8pwHiZCwmm0sMGBRX2P
	9eekM+2MOFcR7K30leqzvb3fzlC8USzhEBZl7b8LsJRMz+XdI5tD7tKR8LxpNBTM
	PMOFAW5mDs2oXsvN7VMUvNyYA1F7UuBaOt3cj26DnuMNs+G7t3EX0xy5TuAVrPW3
	yJPaQyC+m6kSJUjhbuXBssHSp4GQCsxsemk+t4smq+sozU8GkEeiT3ulwCndZDOG
	0JLBkG4oeAvd0Os3lMEsROKmpSj4MWVNyK/sNQ3oyeT0VrtIuuroi6DAaliOuuck
	Rk7DqwDN+9RNC7/I+fhQ3X1tKIBj2fDIbHeqEcvtzClIZejX+15PGnhbLWspZuhA
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2g70-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:11:29 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFBShY032719
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:11:28 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:11:27 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:11:27 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:11:27 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFBDia011081;
	Fri, 18 Dec 2026 10:11:16 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:23 +0100
Subject: [PATCH v3 03/21] dt-bindings: iio: adc: ad4170-4: Allow running
 from the internal oscillator only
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
Message-ID: <20261218-ad419x-release-v3-3-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=1717;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=3t/fQ5tHWtNayCjAajeON8Z6erkmpdEzlXKNWgZNumU=;
 b=WIB1ffgUIaUf2Q75FKBaylsVLXGbK1l9SK/BxnOb04AOcuxgFqockNvHgGdd2cMTYE8z1bVhF
 VYVlFCBO9jjAkc1RVCO5+62S6u4JDQMMPP5KOEbvv1EJKSJHfk4sYHb
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXxX7t1wmCId42
 iggX3QOuPQaEL/ynv9MeLB4VQubdMzq1gFmM73ZMy+5n0DFJwVJP+9T7+GrsrGoR0qd/odg8cEj
 6ndLM/L4LR8n1cZ4q/p1zc45hyArUFvGRWYUN5CfHvnCTziyGdBd
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d21 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=tP_uV4iHDK584_8jcbgA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-GUID: 2EWIR1WO35RNY2Drf1_W2ft8-enpgdjk
X-Proofpoint-ORIG-GUID: 2EWIR1WO35RNY2Drf1_W2ft8-enpgdjk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXxnuntzHNu8bt
 S3lNZw/ZsPoaTm7wgheNwH5htmpwe2K92gDJsg4LxpNeGgkD97Lhpr2ZhT9KYfTdaYy7NYSyxJH
 xM2DVPvqsi1U/4NBf6lSUF9kFnzXTBCZYbck0ThC6SDcGHZrzuuEH9WvJW3RGTFzmHjydjUGNMc
 xQ+wI+Dpyml9c58rHwGX+oa/xwzsfvneUr41tjiERkcyd7ARVDOJpISnsWNJ6br8WEd19SzZ8ra
 E8bUkmeY6RHMW6nDq8db8bhGhyU+Wc6Nj0aXo5++y8ILGsK6l6sBwiFrPqZELFFSiilx0wR9Uqq
 /z19WyLVwuhu77NAL9KpW/nrRVbc/2pScf74Wece07PKkwmv/SqGPCtEs6Eb3UzfoFlyBTtj0la
 Cp1TpI7AcVxdguyxpkT05ZBHKwWDx94K/E4GtY1eleJ9khBWOOfysc6pD40UJPfGSQiPIX4x+f2
 vOY89Ma/hTvUtCotQHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

The binding requires exactly one of clocks and #clock-cells, so a node
that neither takes an external clock nor provides the internal clock
output is rejected, although the driver supports running from the
internal oscillator without exposing it.

Keep the two properties mutually exclusive, since the external clock
input and the internal clock output share the same pin, but allow both
to be absent.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 90ca4e39c216..cf4064b4def9 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -231,14 +231,14 @@ allOf:
       required:
         - interrupt-names
 
-  # If an external clock is set, the internal clock cannot go out and vice versa
-  - oneOf:
-      - required: [clocks]
-        properties:
-          '#clock-cells': false
-      - required: ['#clock-cells']
-        properties:
-          clocks: false
+  # An external clock input and the internal clock output share the same
+  # pin, so they cannot be used at the same time. Neither is needed when
+  # running from the internal oscillator.
+  - if:
+      required: [clocks]
+    then:
+      properties:
+        '#clock-cells': false
 
 required:
   - compatible

-- 
2.43.0

