Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918057;
	b=LPEG7+1hQjDs8z5bGbvUZwidtT7omkwMCmYpFZz0BtYdY4RRQE0hSLKSHFi2KFIZF5qt
	 W3CNpgbiTY2pML23DkBeIj2OirdN0hgi9eoFGbijJQYKemPFmG5dEsCrJcOkA5MBgddSW
	 LDi48WDsv4/pYfSzaHFQLq/8cD6p4slWG1PN2XgYIDuapOKO7AIydNTy7HM8ShAu0yam+
	 HnFOzeVSps5SMtPZLd3B9OJrBWSGl5AdBsOkpFzJnRsrD6R8zpE7ULkSLojaF2N7t2YkW
	 9kKPRGMvli/yVREcBB1aG06jKhNYxJE5w688aR6hHf4ohQCI/b9qrOHou+04WTQmfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918057;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GCcsk9DywK+z5sy+cnK+U+gFZBZfBGBFhxyyZ4jUMHE=;
	b=iaRWz17jqgtqMGI6NYpQhaXEyuB/4j2/QaWf5VDa8yIBmZTGKkyzG1FqjSsiSfiQ6l0C
	 fuNwH0Gy0NGCPg14iO5cMxCz+4iJ1mRxL4mRo5aol4a/rwETigRUWADjgEva8Dk7DUKSQ
	 kn4xB4f+OxRHjjjrOP14GyEuAxFdoNop0n0zr+RN9sEi/unEul0oDi3sQ/fLSTJW72ZoL
	 4/cKu38hTH8OLRVEiQxuPtWiIMqHveCq9thZEYazX3dxvmKJ9Exz8ZuORpZrlGgeqlEzn
	 FieRqpLUTRn9f9sjd61+7B7SoP/Enu0V8+OYOMkTDWbkSkrSHbllrErS0fKop/ZavLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="gctyD8/u";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xvOUPA8V;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13438606A31A;
	Thu, 10 Dec 2026 15:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13438606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gctyD8/u;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xvOUPA8V
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACjO7D1973830;
	Thu, 10 Dec 2026 10:54:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=GCcsk9DywK+z5sy+cnK+U+gFZBZfBGBFhxyyZ4jUMHE=; b=gctyD8/
	uxURTyifODM0Ioqqj3qQTSMcdQMtiFt+DEavcIyKkhzU7L0jAusPl8nsL5PD084L
	18eF+OFNfVNALXC2JGdZodUSrCBvrC6BQEAsZdFEU1o/ljIDdk1+Z4oUg9LIl2oR
	sAblcc2Q+Q74Fb3cJnOuaLITpwqUn/HJ7O3WsD4GKYIg3yuT8Kj7v6YpixygJR+Z
	JZgEeavyvoOLjopnnw0y3RFuDUGoSd8xY8ore8K+lkGFPnCG3y0mx94qSIQQjbB5
	5rRGH60v0cTDgrs+M6fmCb+O4g0Ga1cUYplbTEWRD9qnqAKJqXcW8IqEpopYYN+c
	yoUOQ9ueZNrA/LA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=GCcsk
	9DywK+z5sy+cnK+U+gFZBZfBGBFhxyyZ4jUMHE=; b=xvOUPA8VLUSqDXkYUjdMW
	gDPOMco6EjMSYIlL5G075M8S4Rz6gQ0bswPzNrcNQywcEqFKlWw13tVxiwXrUooV
	5+xrD4+nv22DwGFBZs3dzNuvwk8EgpnZluwDyu1Osvf/hDDHg07+eH117cjos8DQ
	FtgTEbj7s3mPZ1+a2M0eoPP8duNzTAo1w+2dm+zDot1ghB/lJORplVyJjoghCe1Y
	rDmE3xkEvwu16NLHxTtQRhCHUMpUOeloB3M/VwKQ7ldBBaCYFf1EjfXPVDaeFep0
	g/mz2OUDbmj2F4MTf2D3SdAvhg5Ilh0YSof+j6ieahcbR8xxppaaRoXJ9nw9e8HQ
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev47akqn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:54:13 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFsC0j044191
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:54:12 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:54:11 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:54:11 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFrwVF014013;
	Thu, 10 Dec 2026 10:54:01 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:17 +0100
Subject: [PATCH v2 05/18] iio: adc: ad4170-4: Fix out-of-bounds accesses to
 pins_fn[]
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
Message-ID: <20261210-ad419x-release-v2-5-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=2652;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=MTBUS+B40eFu0v/CXlJRuJuXAEbkS+DI5OE9fNJ49UQ=;
 b=viMBaI5QVxRkr7Xtui0+MG8O4imW5GrZdqccRYHmI2oo2W2ecaJUzHfg7penjcweEBTUgAQ8V
 IxFd7EQ+o8oAc13yfY4ADx19llQDJ6REl3QnfImIlYqY5GDsYrDZv/I
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1acb25 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=p0FPYb--UfFQhR-lFgsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: hjaT8dbnM2DvYbgK1hAMkdIBg2DmvLBX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9lXMdST5Uw1m
 f/KZ9yVJMhZ+uCO3CcPdnIZc1WJUqJsRgih21mxD2kDtKh+J/GrAC/jJquX8xyxfBVhT515HOVD
 +v03QB9CE/zB4xKaXW1f+kDHJkt+cEZPL1orbqvk5OAtrg+BY9HT1YA9TmbOZKIV3gN8hW9jQ99
 +7hxBjICGChdhkvhAmHDK/CehmQfOqPkuXlUCpv/5JkkgMbipwBKdGzdWH8flEJ6YA4+aXMQQ/0
 wiOm6LWMhdhpoM5Y3mwgHinQRSPZN+0J/ghc/1JgaEqY2zp8kkdpnRvbAX82oAFqKhL2sr1HwP0
 OWF/aksU4ou0YLldxKGYqwikP2aGmwlZg4CADhZjTgf+N+4fuo+dXPNYExm5Q37CY2nqAgCA0II
 tRGEMAEqOkHAgbaCuPPs5y1Agmfesza8GxY2ktaYy6NW5ZWEH062Q4zWES/VzBbLc7AByOQq26J
 RfjUjGMKdcQH2Xm0x+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX+hvdn6ywvolL
 V8nAqD9zMEmEEahUpbkDJU528ivL8x5GNUVPMu48GD3w+FzAr/u07iV7id8UvwMEvwEHvQbeIr+
 vClgBUWl9wJHLZxqLgZMr471I1QvwKb6Hz/+nX6vtT83FLmojZcV
X-Proofpoint-ORIG-GUID: hjaT8dbnM2DvYbgK1hAMkdIBg2DmvLBX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

pins_fn[] has nine entries, one for each physical analog input, but the
binding also allows special mux inputs as channel selections. For
example, it uses common-mode-channel = <29> to select REFOUT for a
pseudo-differential unipolar channel. During probe,
ad4170_get_ain_voltage_uv() reads pins_fn[29] while checking for VBIAS.
A device tree that follows the binding can therefore trigger an
out-of-bounds read.

Only look up VBIAS in pins_fn[] for physical analog inputs. Apply the
same check in ad4170_parse_external_sensor().

Also validate adi,vbias-pins before indexing pins_fn[]. The binding
already limits this property to AIN0 through AIN8, so this check
protects against malformed firmware.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index a04ab03f3938..9bad480e69d7 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -984,7 +984,8 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
 	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
 	 * voltage generator.
 	 */
-	if (st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
+	if (ain_n < AD4170_NUM_ANALOG_PINS &&
+	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
 		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
 		*ain_voltage = v_diff / 2;
 		return 0;
@@ -2144,7 +2145,8 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
 
 	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
-		if (st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
+		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
+		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
 			reg_val = BIT(chan->channel2);
 			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
 			if (ret)
@@ -2568,8 +2570,14 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 			return dev_err_probe(dev, ret,
 					     "Failed to read vbias pins\n");
 
-		for (i = 0; i < num_vbias_pins; i++)
+		for (i = 0; i < num_vbias_pins; i++) {
+			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
+				return dev_err_probe(dev, -EINVAL,
+						     "Invalid vbias pin %u\n",
+						     vbias_pins[i]);
+
 			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
+		}
 	}
 
 	ret = ad4170_parse_channels(indio_dev);

-- 
2.43.0

