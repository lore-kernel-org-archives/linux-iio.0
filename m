Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308040;
	b=LdvLtTtVRo73G4FF0fUqbAoze/Xf6jdxkqY4W0uO2K1ay7yI4miP8bmdxJQAh0RdzjAH
	 9PQkBv36XK4chKGTX7GY3DFnTwjYO/r9bVxxLKoT6q4jRYDAowCpXlpyVnoHTbYHe/4/O
	 E9poH16WoTP/0qbQD8T9GmGNx/ofGZmQsXA+qMLrFPr8UjkqeMhKi8qA2ISVblg2LTnu+
	 9GBzX0Eqx107Ql48eSrk6dFKzY4aVZ+yhgJKmXzZ64ZDX/JzrkuO7fNKVBkzoMn4ZU+D8
	 VKnI9nclY3KdJ1L8nHa5TKZIyjX+wYMIjAN2BfJzAWAUZe55T3voh+37RImwkDc6KPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
	b=tZLqtUKncxA0fO86P57yhHaiPj5vgkxtdX/EMgAjBTfqXT/7SI9w+dG/KrMsaDbKwEtO
	 iHpTwYuj4ISr2+ZpZ5pOEuG4rHouwgu3EZvQXtv955HrfenqW48r8LMcSQKCOgKYqAH+W
	 JNf4FTcVYQoy2j9mlWNtLAi60/pEY2IWwNM4mx/9aYLB+5e8rlXQ6uvKjJsCmk44voMeH
	 SAd78N7NJdjq6wS60Y4lGrwxwiz8EhmDnNGSSFweoCQrvrtFHsQFWD/2R5qzS9HbOs3D3
	 A338EbeE5o4kWYGbpv2yevwvCpLTuld5UdFxRJk1EB2tmid2ErQQ5PnZlu4omsvUr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA2A606A31F
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f154008758so1298009f8f.0
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 10:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308038; x=1798912838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=UNcJCFkkSi1nF+cd8LOwZzGpgMnY+INWTYj7igyCfYS2Mwx/aiKiR8aCncPIC75uqg
         GyA158RuNcgdOCSooMpUgrXXKo//BxiZZB6NaK9UdkTezzuZb8WW1yWfCyNawLX8W/Ky
         sxu5vkXEtNtby9Qso90OVdyyV/tqP6bqLLAA5xyNMMxIXVKa7KPOpouYbTsCW2nnR/aL
         3ieDt0lARiXz1vESgqrk7GFosSCQfqR/Zdm+X4qvvZFSZCMbL4p0SCxLVDRSfpM35xNx
         wVxaHiAh/qv6boke7RDloiGZKIramjgQ6Q9nT7Amkf2o30F5niwMaabCeadzSt+P4lLV
         W4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308038; x=1798912838;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=L/8Xv4OWX9bIgdpe+NyQa7LOZyFYb0zQq3VLM4RwaUHN4GLeGZxLiZ8H10bpbt6UdN
         IBdOqpRwR+fZUP1wEfZNw1IShGmKfLp6/2QNd9H6gOsY/NlLo4XTVXHeOcIqZr2awuuk
         eLfykDmD323sZnHQcpmxyKtKdNEpzlrX2QHgSko80OGPvtBvzTQ2o4Tt05k4WdZZ2XMq
         hJ0WwTe7J9AddVO4XmGJF7cu3bXeYb+gwb2QhGIte8XXCwVNNlhoP8lRft+ABM22hR64
         JC3u5Wpq6GivuTZ+ry5ijjv9w6lPr0joQ9Bn8b7bLSYN0eDFlxeR0ggBs8V4p8yvZmIG
         JJnQ==
X-Forwarded-Encrypted: i=1; AL+hErGBtIxHDZPib2jZXm1scgpFa0ZTXmZmq1K0PdW5eaoEfCXWMy0igZ19I5YCSN4bvXHuntICnaiTiII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyyihzrBdRuAgHLCGZPm1jjbUQ9nx+MJfXSMIS+tbu1xVuyWp3
	b/9A11lnwMCk1+8Q1yf9JE+BSPo99512lVqiA2jU4OD6rLk0E8UZ61pq
X-Gm-Gg: AZFdTZfME3+9Vq63XBUfLzNUEFut4+Mr7DbQlybK/CuSkP61gXfwR+Zic9H0qND9USE
	6sV4O28A2SRnEyVsJdmVsd+ZzDVtPWwKcDGypIs5TwaCif/DH36oQkKlZfQERURAuucrTWEQUi4
	UFc1e8FzJAGb3b5Hf/HSUWSXex7WmpcEXRconYUH65IONKSZ4ufqsLr6er6Y7BLZ+Nrfq+GCa6M
	y1C1nNjGcayv/TDSNPVOu1LGQo7bC7KsjhSC7c8xh+nn7B7u+sYLwPZLFaG+OZAFxhc3kWWNplf
	0oUObm0kKfrm7PAUZ5r7KyAfSTdU4iB3P46BXT0T+20RBre9oMxXQdOUjYlv4comAJQD88mZR12
	WUyFURrFZDQIKw7iakTYY0hQTwBfcWDJhf4GoL65u01dLg1vT35qGfubeH3I0tRTUjafJXak3q7
	PdAtQz0GQTjm/0Vq1O4Aww697kPgHIUNLH4SZ5owfoyeipMJukjX6zVQgZ/86t9wG2iBI7UG32u
	BErlGibAQWv5MaMozBHRQMg8oROW+ruB8Vrbah8hlFnd62ClPsVNDc22bq1I1qwbZ11WAG8+365
	z8zLNI5hPX3sRJqdGc4nZqMWN8JkTkDrJI/06ksw50RXty/p24SZJETSk2ILr+WX6VN1dsHfQUz
	9EeuL49hxNoklKNU=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr144457905e9.32.1798308038369;
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm24521028f8f.22.2026.12.26.10.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: hid-sensors: Fix divisions by zero with invalid unit exponents
Date: Sat, 26 Dec 2026 19:00:16 +0100
Message-ID: <20261226180019.184316-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Unit Exponent of a HID field goes from -8 to 7, but a report
descriptor can declare any 32-bit value and hid-core keeps it.
hid_sensor_convert_exponent() returns 0 for the ones above 15, but lets
those below -8 through.

split_micro_fraction() then divides by 10^(-exp) stored in an int, which
is 0 from an exponent of -32 down, so reading a hysteresis attribute
causes a divide error on x86. hid_sensor_format_scale() rejects exponents
that are too large, but not INT_MIN, because abs() can't represent it.
That is also a division by zero, in this case when the sensor is probed.

Return 0 for exponents below -8 too, which leaves the value unscaled as
for those above 15.

Fixes: 73c6768b710a ("iio: hid-sensors: Common attribute and trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
Commit fd4c92bbd3a6 ("iio: hid-sensors: fix a division by zero") handled
the exponents -7 and -8. This one is for those out of the valid range.

It's independent of my series for the unit constants and the report
interval, and applies with or without it.

Tested on 7.4 in a VM with an emulated accelerometer (uhid), once with
each of those exponents. Both hit the divide error without the patch and
work with it. I also ran the conversion for every 32-bit exponent in
userspace.

 include/linux/hid-sensor-hub.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index ab5cc8d..e0d8007 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -265,7 +265,9 @@ struct hid_sensor_common {
 /* Convert from hid unit expo to regular exponent */
 static inline int hid_sensor_convert_exponent(int unit_expo)
 {
-	if (unit_expo < 0x08)
+	if (unit_expo < -0x08)
+		return 0;
+	else if (unit_expo < 0x08)
 		return unit_expo;
 	else if (unit_expo <= 0x0f)
 		return -(0x0f-unit_expo+1);
-- 
2.56.1

