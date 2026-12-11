Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020864;
	b=mOnTzk7dVs+omnI0EgpxbrbXcMFbmM5p+ncbLpjFiatsALtrtT55Kerzj01Vl1N4IQv4
	 jhklg8ej1FyXovWXXweKq+ax75k8qzLMVPYLa1EmJfXINquRjpdMH0X/0TQpjDGPgtX9Z
	 mpKlKJbRYCEr1nEDhiiKiJE3mwwfbpYjKlsPx83jRUm3f1yhMk5ysyk1Lr203Qq+xhC6b
	 GtZ5PemkvvcxsoWc9727wTnGOpIsZpIMYr6gGtXrG7GtPXtJU+MNrtIiAFNGtW1Lvspst
	 MQcD7SuFhhs4RoNc6FxtXSad40bod6OfLcYcx+VvD2yPKg0VJZ9xGwT8G6I/FpRB5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
	b=G3N01VCJjbFvf/eoph8fVlavx6FAad3E09LFm7wQ9hWvl6mmyusyWZloTGXpy1f1/UMd
	 CMTUilIA4lRQgCml+q68QhgMRrMUY+bT3aYffRZ4lnyA1PJVPQMAICqIGPVtG5VR1sMYR
	 LVwCwvyQYvCINzZ6q30nXyTOTXjEeC94yXYA4Nu0rl65dMBD5gNTnGHRAcRD/wj7P5R6x
	 /8Rjv6T8RuSQLRG1ZSfgnPxzLPRkuLUIKmFTXA+hyI0ZeV2mGRKrmeFSuzx1mcmTRLBt2
	 kzZOHnT01N6FdlIBOARsjo4CCZb3ZA+f650SYTuGQO1M4aG2s27eD3fInVVqI8BZOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUDaBBV+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AD3606A335
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AD3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUDaBBV+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38751528506so193284eec.2
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020863; x=1797625663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
        b=CUDaBBV+dfaWipWlGs4qhy4kzXUbazcryMVCnFEjJgqhj7sPhAIIFz6lmqUjmNl37o
         WMMex34uIWqN8fzRtgvfep7fHTafDeVaYOgSu6YdEuZdiSLRZjZ1SSO1V1UCKWHHT91D
         GlBkYQMNf6yodnEiEKk7Pon8aGqkSp7wV/oV/NNksiO3x1+2wYhxFagr4fQEX6ORLRyt
         s6H/T96FyR86OhnVDKfKgZW5pr0MPet4jxjVlvFMtCpobCU+05zmGUwwoX8gSPm0PgTO
         pqeTrv02ddX5ZB4YhpvFCXN2sLYA/PQVTEUa4Bej8CzGYw4FG7XUa8bY/WKTFhKz/8DO
         BFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020863; x=1797625663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
        b=VZPGeXLxpiRVjpmZkYuJ9E/kBPMaMu5DJub2L1C4aFbfBhmEqDR2gRreileiG24gkj
         uQhIvOEkiiEEZOgBbCug8rsqZRQgmO9NYz6L4cwHiTBcPsZX7/l9DdGxA14gZV2KWXe+
         qO5I52nwISreTX4bfhLvcf/aEMRO+ipFbmmCXFIzCgFN7WByke4lEzHBRKEYWsCcFNmd
         JZHOxsApD+elRznHzK0otJEZYELKyONYdNXIK6Vg9ucQtyKeJDRJ3r52H+HqhmfRs6Uv
         6pdbDfmcQexXLluwppf+23P6wdxM0IlRKl5w0W4jeNcwjfJcsbxR9zaejmfnp+kC301Y
         q7Ag==
X-Forwarded-Encrypted: i=1; AL+hErFaRXKcr96XawjAvfsD08bJnEE2IUI1FsJTQ5QXmo3y2w6f5OCnwN6YwAU5M17d56mvKAY3K/8s50w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVsnb9oFbhTKqsCX8tbzKZ6iOD5Qkviybaf1mLPHVoJYozaxu9
	B19M0nWMkq1tmsTKfnBgjwnCwcIOl9+cWQ0ly/Ba0LOa2mgNjuv7e2Fs
X-Gm-Gg: AZFdTZc3fDjDAs9AkwXjw8GCObU2KsWLJQqOghsbFsjvEfoaXsx5PJLQ4rwrPtUn+UF
	LoO52nf6pqGW1Ca8gH/VPTIzbMrzIkWEDp6YNV4PM8bxg5a+A13jPAMMBP/kkbRgTvuKUWSj04v
	y0aWON7KyFn17YBHzZummDwvCnamHW4D5N4MavKfUtJob0NzIGvIiIYFzLWI+6n0NZZvV+FrMNq
	6gmxevMKPVBklSQf3spNXZCq+Uzfy7AxymVmjRdVkkNo8o7TJiChsZQYRIYaRX2m2GfE4v0ojn0
	vkI7RZdIdQ0JL3nEI1jk1D2mMZUc3qQKKaY4AoClrfwNmCI+4WbF8k8hKWCb1wSGxrBibJl8AQT
	KLf6LwdOmy6jgwuAcw+xe3eAE1M+aRf8krO807+/HTmMMtlkEx7vn0naVTpghf4lBd4ts6BrFOe
	5KBh5WyJOck4MYImlrx17AcJpZrRBi2pTpqiMr8VJ8ihaH3xGDSqJGoJo3gcIQjHtSAFRVMd616
	a25ZPeQYA9B8YTCmRuuFUEF02EO72qIYazM6ldI0jNN+mXMBj9HkmTO5AoWcMJgvvX+Zzb/wQve
	Wfgr2B/8oS7WrIogVbW2eOvxSFVOVf71+vf1MHUOSMfe+YQ8DJBQ4u+cHkvFYEns/wSyhj7H0di
	i3sWk8zNIut3E3eEcXJCL6SmWoC+CMaBjicSq5K3JyDP37KhRiu7s9kN0AZL/xDNuxiiNEJVgry
	LDvy/wmoyItDo=
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr169127eec.0.1797020863315;
        Fri, 11 Dec 2026 12:27:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f38e86f6sm1062482eec.6.2026.12.11.12.27.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:42 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: magnetometer: hmc5843: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:57:37 +0530
Message-ID: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

hmc5843_read_raw() reads CONFIG_REG_A and shifts it right by
HMC5843_RATE_OFFSET to index regval_to_samp_freq[], without masking
the rate field (HMC5843_RATE_MASK, bits 4:2) first, so bits 7:5 of the
register stay in the index. On HMC5883L and HMC5983 bits 6:5 set the
number of samples averaged, and on HMC5983 bit 7 enables temperature
compensation. With any of them set, for example by firmware before the
driver probed, the index is 8 or more, past the end of the table, and
sysfs reports whatever follows it. A rate field of 7, which HMC5843 and
HMC5883L do not use, also reads one row past their 7-row tables.

The table is reached through a pointer in struct hmc5843_chip_info, so
UBSAN does not see the access.

Mask the rate field, and return -EINVAL for a rate the table does not
describe.

Found by running the driver's unmodified source on Linux and, as a
user-space process, on another OS against the same random register
contents, and comparing the two: the values read past the table
differed.

Tested on Linux 6.8 with a simulated chip, with and without the fix:
with bits 7:5 of CONFIG_REG_A set, sampling_frequency read values such
as -1461469528.020621, and now reads the 10 Hz the driver set at probe.
Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/magnetometer/hmc5843_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
index fc16ebd31..537ef25ba 100644
--- a/drivers/iio/magnetometer/hmc5843_core.c
+++ b/drivers/iio/magnetometer/hmc5843_core.c
@@ -384,7 +384,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
 		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
 		if (ret < 0)
 			return ret;
-		rval >>= HMC5843_RATE_OFFSET;
+		rval = (rval & HMC5843_RATE_MASK) >> HMC5843_RATE_OFFSET;
+		if (rval >= data->variant->n_regval_to_samp_freq)
+			return -EINVAL;
 		*val = data->variant->regval_to_samp_freq[rval][0];
 		*val2 = data->variant->regval_to_samp_freq[rval][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

