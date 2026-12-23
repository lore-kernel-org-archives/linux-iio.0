Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989645;
	b=QEOlaOyCT/AJP1m1keqzBeRyQWYKiqe1xFirjwYOh7B+VcWYUvYsfYwHXNAPGw3j484r
	 bTTvGDUqOkN1EluP5mp80XLEG6o6NDWW6UZcNNiLhRxr0J8BpcY3RmmLSfjMUP+h4dP1h
	 4mxImo9RYQaytYHRhooHZ74E7m8FHbdmHcApSP2dL4gcdEzEX09VoknD3XK14cvo8w7/J
	 cpKJbnCCbOvc1NeEmAmy/ldZIwmiylijCDzv8sLbC2ZHmpTLqVZHzJ4jjLMOdWraMT4+r
	 ZqIMQ+E9OSq4cOHSySOS70IbrVB7dpKTL+c77iztLEDM1j1rmtrnwUcY4AUO5XNetsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989645;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mRX+CdVLLmGzGi0vLCBzd5Ug095KzG74u6LDm3g8Wyw=;
	b=G9HSahyVOt9rcE6wn07B24c0RImCJRFx0C4ZHpCAEW6ufdatavh9NIHLw7Fa8kZuPRPp
	 KEtHzJmO90kEhJV3zzcKCKApfdOqjQMkbwCeQZVq7vfiKtJR02XTbHfoHgOuX1Cr8HbZr
	 2EGh9CueOWmhm/vFewgmPqxHB2Rs8YEmmsFExfKCXkAcgfBRKYqQ4Xft3DejhMrV79clY
	 2ZU+h7itRhFeg+GR4GWgBiDq+ye/yBQPxa3dv8g5rYeg/jFWm54bgIddD9NExLapYuNsF
	 R0WkY2BrpbLiZVWI7ezYJMAczQ6UayFIoqvSo4+JR9WpmnsOXz9jLYw9+v0mxB5RHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Elv3ozPc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QPgGx7V1;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F6606A31A;
	Wed, 23 Dec 2026 01:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Elv3ozPc;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QPgGx7V1
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0idPU1252549;
	Tue, 22 Dec 2026 20:34:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=mRX+CdVLLmGzGi0vLCBzd5Ug095KzG74u6LDm3g8Wyw=; b=Elv3ozP
	cE68r+olvKYbxje/X4E3425qaM0pWjmRVv8aHeex+4YzV4XyeAgisYKLZ4Gqzj8l
	EkHCvvnvJP0VeybM6wgNbeU03YJ13UqlOyP/k8R4prL2zve0ZCoV+1i/4nEzTHe7
	go7gRGz0vIqHv8l4yOicQRJFdveIP8AmpoUNFS4KROcZSHceS7CmmBPDQyUrRhQX
	MGMTDXtBU0QSLGOQAvGQSreZ6ISqg7PV8M4JQYEL4Ovmvkmjp98GbqhR4pnbHESf
	POvwoJXHBSRZnjC8PbzKyEYWrAggck/v93JYMWM97cZWUq5BPNEhkGJAtCfFGLlO
	B+TcI1r+8eBLaLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=mRX+C
	dVLLmGzGi0vLCBzd5Ug095KzG74u6LDm3g8Wyw=; b=QPgGx7V1hckUM7EDbaggl
	lotpA9jHTGYccE0tj2lZwPmJSlBDgVmRygjaQephurfTXU02bVAWht/eIjR2YxpB
	oAycq0J69P4l/LAiY0C6UAkS9v7TykfycjsbZluVXuP1cd3eUaZiNg23zA6ZdBxn
	lWVRGUOOrPe6oE0GfKXXKySNTWsAKRT68deLq8hEs17nkVeDoVFk4D5ikfm81iXC
	t6PVAyC2qZNDZBIsIl9AQKH4ysIGlp+VtcXxvZi5fzClQ28R+Xp98o5j16kePXFK
	YpVVEHEAGXki6kcN3HcPvei2oBGZ1YI1MW15H8sfmmdfHNeFK1BOFIXEikuTlP+T
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mhug4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 20:34:02 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BN1Y1EN063217
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 20:34:01 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:34:01 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:34:01 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 20:34:00 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BN1XnvF001249;
	Tue, 22 Dec 2026 20:33:52 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/3] dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
Date: Tue, 22 Dec 2026 22:33:37 -0300
Message-ID: <35485315d059accb2324e7c8823228c387a9f46a.1797985718.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <cover.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfX5jzbCMxkozBd
 jmbTC/cbNHRX+hzUWbvihTVFbSZNNIcierD1M+lGB7/ozg07/XXdlnigJErdKeiXutMswqFOAXz
 YvvRx5OpfZADM7Wr45f9ZPbOMV6jJSXcdJqPUmyUhBYxkXK4qw41RpY0ksPC2W3zGvLlDeAXMhD
 G5pULCSnJxH/o+Ba6lxwaeVthgVJnA60p0nU9J/jAjTi1ZXWWlbv/6NTwXbh9niPg/ZRxIyRmBx
 9qjfIkbOGnk3cR03lud9geUyLjRQG1LfWhuRtI5kH12QaFEmiidBgcbjegBWpGQ7E+VvPEpGExO
 tmuq1erhu2F5S3MsD14nrQzTp5s4Up1bNHNTcK/nO+e7Mh1TfRGeAoxJTzaJ9sC755CBEsxaAX9
 opT4uABmkBS4vvQTZGRzV2nHqw82uL7DmFVFmlCpRkttHzcTKV8Nab2S5y7JYE/9GLdj5kyPg8v
 A0B2vrhzYFpTDrgDSpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfXwfCP1W4BDKep
 nCfwFAmw/d3bXT0QRzBCcSw6FlLxT5Y16FyodN5dW2RThp6SrrolgJXz4GbZq/3/zPC3T2NT484
 MfxO0KRg+Z7KziuWsqMUKdWnUeM1/tVNrxyDiKeXBO1CQhmB72Ho
X-Proofpoint-GUID: fe2tGKgQc6uRWUZcWZ_ia9ZHWSiNKlsg
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2b250a cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=XYAwZIGsAAAA:8 a=w7tsyAzgxYwgYQVzp9cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-ORIG-GUID: fe2tGKgQc6uRWUZcWZ_ia9ZHWSiNKlsg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230006

From: Jonathan Santos <Jonathan.Santos@analog.com>

Add the ADAQ7980 and ADAQ7988 to the AD4000 series binding. These are
16-bit SAR ADC µModule data acquisition systems that use the same
PulSAR ADC as the AD7980 and AD7988, and they are compatible with AD7983.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Jonathan Santos <Jonathan.Santos@analog.com>
---
 Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
index 96e01a97dd95..6e11c6e121e0 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
@@ -33,6 +33,7 @@ description: |
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7983.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7984.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7988-1_7988-5.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/adaq7980-7988.pdf
 
 $ref: /schemas/spi/spi-peripheral-props.yaml#
 
@@ -83,6 +84,8 @@ properties:
               - adi,ad7980
               - adi,ad7988-1
               - adi,ad7988-5
+              - adi,adaq7980
+              - adi,adaq7988
           - const: adi,ad7983
       - items:
           - enum:
-- 
2.34.1

