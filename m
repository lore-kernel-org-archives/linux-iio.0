Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805665;
	b=4P99Ma18XVdJKzpaYIyzLLIqf42JyMd0PxIJIj9OcWA1NpYrTX2rO1RlQ58AptPcbtPD
	 GsvzoN9oQIek+Akq1xYR7E3NFYKUBQFymsaAf869CVOC3iyXVdw15yD9mDuRWdIeD3+a0
	 WBQuLVdGNXcabjfNpw2VddjPhaT9dyqJt8G563WCLJakuByfFlA09D8FCr/PXowsdgnYE
	 U1XB8tQ4KmdBtat/jCHKdLIRlTPjMx4Jni7y4DggbrilNN4nCdjIWljVHWIoz6TGlnjOS
	 UvLjozGGqlMNJGn7PwWTT1xVCE2aUFpOIRnaJl+8jqCeGMyKsDZezZ/1Xquz0HLHA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a0QYEZzK5u/04BxVoNgJWmWRnqeeTBcnTNGDTqnZDW0=;
	b=t9TdOEKE1BpkeL64GTkRJxFNUiV5MeHczVnlcvK29Zk/ChzQp0EA2ZVVJT1Zp3psz7nE
	 xacVFP2Nt0FlvGTSQx+MYWGtRAZHRN1jig3M8koptvU6Eh5oFP28wFqvHjRPZOQmxqzx7
	 KyLC9YKZySE5MwPd1DljQW+ticjm2elgq6E0BetUTsDV+8MZHTiU68V5+2eb3hF6k3p5D
	 WjFim3O/YBhwgEDQ8D9bU32lI7HCYMnIXyrXOC5L08WKkQNOUeo76VBYBnIMODX4vTzsP
	 k682G+63BWGHnXkRnFsyjmGlvpTPT6Y/ns3sMpVp3X1cOf1cnSfunVlJ9hEtdmqLvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1bRx9gJ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1811606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 12:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1bRx9gJ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f77259413aso45203985ad.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 04:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805664; x=1799410464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0QYEZzK5u/04BxVoNgJWmWRnqeeTBcnTNGDTqnZDW0=;
        b=U1bRx9gJz7fZv7YgS0Y8jF4giAFOfjyr26CFwxKO8PsO8ajyrJk0xRzjQFGwGNW0MX
         MaVu/HWhK1Heqb+tk9Kr3Y+aKFE8kZ/BZC29MgdgCuNn5C5levxyIqgZGfDVoocziiL0
         g3ZeEFZHlyboC98wJ7AhB2SxIhCQntPxTydsDUFlw1XoIDi/dxaTIM7BXA3o6PKSGySH
         25GEwgNNPY/fE/qONGixpVgUi3Kyi+r3G6uPCkG6cr6+v5nbUyNMpns/i4Q94NBPy8jN
         dT7+IHSVr/oNugFn1XVlIHizabz09c5xLHyy9310RaGwMiEOjKj+vph7R2XzpN9ff+7G
         kybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805664; x=1799410464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0QYEZzK5u/04BxVoNgJWmWRnqeeTBcnTNGDTqnZDW0=;
        b=QBWi4aDCYK5kkZUi8Khkrpwc0UPUF67sn0d6otDsWCzjiP9E9irpMz4FJsZomsQz6a
         HswqDK6eNo85p9Sh86B4SgYMYqj3wnIJlIq4ZOF/S0LP6Aj3Vb9Z9Ury8j+EAPIzNEfd
         xKaSgA2TGo9dA5KWJ3l5uMri69b5WieWK0E4MxEbR+n33XmL0OwZkCZAw/eyyqpS8T0n
         M6kfsKFJXyJg6irI/H2RG3W6xfjdHRhG3CVXDOOzRmZbbbYTxX8JnOIXzcPHDugp0bSY
         4Dx1Ubo36piBxnyfJvW784cDj9XMJUlqvFV0J9rlwpcJpnDLqjWiqIS+L63LCFwqItkt
         Q0Jg==
X-Gm-Message-State: AB4q+uFZLujRHfqClfIfc8OBaVHhQ79IQfCYhG0u18E145lTV5yw7aOF
	EoY5CBNxHLljZqU+jj6XCWMRLsSWOxa0vorRUbljEaZTQTpRB972B5R5
X-Gm-Gg: AZFdTZf5KiN/4YBNrTBuGkQw6KFE6KiXhgTyTjREOzZwSfH0AUU+RgiMVP6Tl9oUF20
	S+iyVZl7w57OVAUuAxgJwispa9u85IjBBaAQRztVjCs3EK8dz1b9o6cBr1M9SePAuAmlChL/Skh
	/pAFgVxZ5prftMDn7+eqxMFMAGKobf4kIP8+ee1bDMBozAA0fznQnOFcLCJu4P4mtgkgvWKaaxz
	Bl0JesjOj6lBrcEmYfmd0gZaoQ0FR3wUfsrOuxRVfZFiHX+MowmflfvDox3FiBSQniehmpiMU+D
	3EoRJ/xjbOdTQv3hFt5eeQkHH1DZZBmm6jD93VWT77b91igStTHAjA1ci370lykjlpyJvb+OZIO
	WJdSfUZwei/x8JXtXRKs6jXfe16jJISnE6POaN7Z4CmO3ka5RDfeIc3egLgdpLr+b0SG2zVX72S
	fHLh/4fQ2KfkQSvX0nqtWjpqArkMwBHtRAZSirJKaiC8iUGPYQiSw3ukA02bMPDmz5mIkzZ/Ipy
	d/NI9X99U+kquCP/mL3xdomfwR9dJZj2oeJJvwwFsPxZhG/wSu12bRutUB54u8SzQKpxYOxxq2C
	p6vf4UIzIdjcI/nTHweD0qUetQutCoilW5AR6m0r0gWiZImeve6tMmFG2coKMhskNFUfbg7Bxys
	pOWBYe7uGSmr/7Htmgs17mjZ36U1XMktnqOzOj7y7aGImq7DrMc426bhZd1Bt+YoowvVjyNKu2d
	KW6DkacA2y4ABI35Uh0Q==
X-Received: by 2002:a17:902:fc46:b0:2ef:f074:c90 with SMTP id d9443c01a7336-2f7723718a5mr246560735ad.44.1798805663933;
        Fri, 01 Jan 2027 04:14:23 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm236241805ad.56.2027.01.01.04.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:14:23 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: linux-iio@vger.kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	paresh.chaudhary@rockwellcollins.com,
	patrick.havelange@essensium.com,
	matthew.weber@rockwellcollins.com
Subject: [PATCH] iio: temperature: max31856: Avoid applying the cold junction offset twice
Date: Fri,  1 Jan 2027 21:14:13 +0900
Message-ID: <20270101121413.826-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

When the internal cold junction sensor is enabled, the MAX31856
already includes the offset programmed in CJTO in the temperature
reported by CJTH and CJTL. The driver adds the offset a second time,
treating the signed byte in units of 1/16 degree C as an unsigned
value in units of 1/64 degree C.

For example, with CJTO set to 0xf0 (-1 degree C) and CJTH:CJTL
reporting 0x1800 (24 degrees C), the driver adds 240 to the raw
value of 1536 and reports 27.75 degrees C instead.

Read just CJTH and CJTL in one transfer and sign-extend the result
before discarding the two unused low bits. This leaves the
thermocouple channel unchanged.

Fixes: fb55a51310d1 ("iio:temperature: Add MAX31856 thermocouple support")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
The MAX31856 data sheet describes registers 0x09 to 0x0b on pp. 23-24:
https://www.analog.com/media/en/technical-documentation/data-sheets/max31856.pdf#page=23

I found this by code inspection. The driver does not program CJTO and
the reset value is zero, so the default configuration is unaffected.
I have no hardware report or known board firmware setting a nonzero
offset. I am not requesting an expedited backport.

I cross-compiled max31856.o for ARM and ran the extracted C function
with simulated register reads under QEMU. I checked zero, positive
and negative offsets, negative temperatures, the thermocouple channel
and open-circuit fault handling. I have not tested on hardware.

I used Coevon to trace the read path. Codex assisted with the analysis,
patch, tests and write-up.

 drivers/iio/temperature/max31856.c | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/temperature/max31856.c b/drivers/iio/temperature/max31856.c
index 061f6fe6d..45ea48ff9 100644
--- a/drivers/iio/temperature/max31856.c
+++ b/drivers/iio/temperature/max31856.c
@@ -157,7 +157,7 @@ static int max31856_thermocouple_read(struct max31856_data *data,
 				      struct iio_chan_spec const *chan,
 				      int *val)
 {
-	int ret, offset_cjto;
+	int ret;
 	u8 reg_val[3];
 
 	switch (chan->channel2) {
@@ -177,22 +177,10 @@ static int max31856_thermocouple_read(struct max31856_data *data,
 		break;
 
 	case IIO_MOD_TEMP_AMBIENT:
-		/*
-		 * Multibyte Read
-		 * MAX31856_CJTO_REG, MAX31856_CJTH_REG, MAX31856_CJTL_REG
-		 */
-		ret = max31856_read(data, MAX31856_CJTO_REG, reg_val, 3);
+		ret = max31856_read(data, MAX31856_CJTH_REG, reg_val, 2);
 		if (ret)
 			return ret;
-		/* Get Cold Junction Temp. offset register value */
-		offset_cjto = reg_val[0];
-		/* Get CJTH and CJTL value and skip last 2 dead bits of CJTL */
-		*val = get_unaligned_be16(&reg_val[1]) >> 2;
-		/* As per datasheet add offset into CJTH and CJTL */
-		*val += offset_cjto;
-		/* Check 7th bit of CJTH reg. value for sign */
-		if (reg_val[1] & 0x80)
-			*val -= 0x4000;
+		*val = (s16)get_unaligned_be16(reg_val) >> 2;
 		break;
 
 	default:
