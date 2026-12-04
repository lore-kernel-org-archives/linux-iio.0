Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401936;
	b=rA5MLj6UU3ESS1hr2qkzqTRxPZ1WwcXGYT1cKH8SIu0NcMEQy77MZSqNXz1E+DXW6Ox2
	 1+5luQkOlx+fLYzXvYOE1mbBB9eaRqrp5k79rX7hNk8AdPC7dbyjlNzc23DCa0kFtypoR
	 OARLG3I2qbvExrmu6jPwAhezwmDfGsLPHGZvvieLqVdoSPeedO7aFivtFY1+FaW+uDVvM
	 EfMfkOPVe2fg2VlvmPKiu9TPNJlaDS/pUfG2oiLERfxGuHJNWNcAblSEGSD7nJZgEq4Ll
	 sTObvJMWA5WjozpQF6uCKVI9BjJFszfbGgItNPd+A4q1t6ibcs6FdRJfOHD6mijbcbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
	b=lFKx2P6wUulV8gH7DteF0SX26pyDPJwj2ZdIkS2Ec1i/THwUbn15DrBTfKqiyzvjOzmD
	 I1c+kASAj5aanXEIk/CH5ND5fzRxXoXMPkdwyAl87dGJNQZSjHFeIsJP8VY2QOJt/HkDs
	 tX5M1fuTTkqG7wX9pZVPBQk5zj/9GkKNLGjveNS/i1fxVNTMgzKAezp7HBxcQ06Glabqw
	 Y02MVfF3eNnooMEwHPzTMfG+ksrYpXNTZG8stoGusCpt13GPT1Mu8xvhoMxVhTQPeaJp2
	 Zr87RikS9NWXFRY6yLsprxwFN1yQOwGdn8EA3Uy54dswmMAYln0/J8S6sGukTSYMOOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5Qvak6e;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A962606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A962606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5Qvak6e
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so1830622eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401936; x=1797006736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
        b=K5Qvak6eM93tDIeerUhmR7mWMOelaatV4Enhm3Xt4WMX7Q8mJSfVHJPs/0it0d96jD
         fBeLp/mW+R3Vz+cuEIRsPZFcTSAm/a0xUYgGva5j4bZOPX7ySGhjXSdyXKkBLMQonqqF
         DAT4M8kRQvUsvrcH4BEU4PVb6UzL1qZWeROl6pXUn2NuDSHFctQ0xWF2un/OyvxFdtw3
         qjaQPToUo5+LM6yCeJv7hCKuklYm+ba9JF7+g44NCI+J1LQNrRJKrBavlO0pLK0/wIux
         pIVywpIFRHEZwWUP4OCFMPnFsXnhNHJ8bHrifQaQGPPN4G0izeOlnkarr/sGtB+chMEO
         hyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401936; x=1797006736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
        b=uMo5KmvzG6F2CbMz21Zm6wkSzDP3Lz8EhnzsY8Yg1iZIEllEm+ZugDKQJHuFCkaocW
         CiWbVBBGqfhWFw7Y8A/HyaSVdrIDasBFfCsAR3LUJqPTAQdhUUVnjBG+OHcjo8sjHFtf
         xf2Uocgll+hzG/cwcWXcwBiHiOb/4H/1CGIO7LrZg0GMMGpQ4rdDyTJLTsc0bWQhv3OY
         ytlJOcAt8yYUlIGoEG7MxvWIsTVx3g5Q2V2Ae1KvX1J4owfZ4Rg6C1JBeQQPkbaww9O8
         vxMIdOgLNm4UtV13rQ1kT91veS19ZvVxFovadCckmisY3bmkb0QX7ePt+kt6mN3lny8o
         G5ag==
X-Forwarded-Encrypted: i=1; AL+hErHxP6TaB6tLLKyvL9FPr3jc0q85w2CzqtJqQBKx1FX/vHkj46BJWzkYMI+nKZ7NVJjIAP7MiMqAhf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKbbIF2HlxbQ1HBei4gxYOYjm+Ok3x/ohr3djTMqXyPvqmRjHT
	s9jeiovzryb9jmz8s6zbo2kyyJejRWlGNHjxXuPJJeP6IXprWhTta0tMFFWlE3OBNEP9hw==
X-Gm-Gg: AZFdTZfUt5YBlRgK8qWuGn+vFoW2SljzrDgJML5j9bX10keMz8eORQ/NIOtVIavurjJ
	SreTLqX16KWTLG9oQ1iyOa/gXQ4wiuZlMlRNxwOOHfqUZmr7vdqmOl6FVihdVTEA0P+cLIKu6sz
	1/3o6h7XsHrP118V6gbL8fGYPWqgI7OvOI3r2rlFRtlzYUcPqOTF1C/kjn9Uof2kIl76WW9s4wJ
	DWRbTb+hl4q0rN1yeksU5vSkzWrJ0JwSEAbe4o90scX4SbV7SHh1UO3vjrIcNPpz8oQPZwON0Cn
	UMsV6YQ8WPNG02uQpNWcBbLJPgaMy/mcgdbUOb6zX1NQRVgij1gqxiUw91/vfGOVTmvjIvbjpJh
	neO3kPiI/m9kWLt2vBHkBlXZQX8oTaGO5qAmqNliHH+E4juE0JxYkFuyEJRIGqXivAo7xOH7rnb
	sIO9+9Nxp0iSLrrbaR1GjsgH14Gcb+ybZYw/f8ChEOqAK/x0HtzhBWu2nX8ezQklBUzH2G0czLV
	eQega71I3/qBFnmC0US1EQ+/ZszhYOjVlRLhIpmM4/hQQ0p7D+ladOXWmo1zEvoOSgpb0xMk4FY
	tvvISaAqbsj5rTCuvuby4UCQiearhVqu6GgUdEfg4vK0gZPMh+Cfn8xn/uUqpejM/AewPSBTQC/
	9gJE9oKDrAQ/GMtn9B5vmkJGgAqwT7lvMTite4q1H4bTLnfoPlomBGc2BmPsZ3o0kT5x9bNaCXZ
	j9rDlh0PcSR1jVczCJKu4NaEI0XI7nkCgtGqIKooT0Gw==
X-Received: by 2002:a05:693c:41c5:20b0:387:5159:e7c6 with SMTP id 5a478bee46e88-38751e5604emr2160921eec.0.1796401935399;
        Fri, 04 Dec 2026 08:32:15 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:14 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 1/3] iio: proximity: sx9310: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:56 +0530
Message-ID: <20261204163201.924347-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: ad2b473e2ba3 ("iio: sx9310: Support setting proximity thresholds")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..57a764075eb6 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -621,6 +621,10 @@ static int sx9310_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9310_write_thresh(data, chan, val);
-- 
2.53.0

