Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020660;
	b=Fx6fK+hWAOvpRTvwbjHD+avNmTV+/apfs8RV9NQfHovf775AxPhbWFg5yzBivhNNMvyD
	 B9CtK6La6YaJ3nkOmUPkJv6Q7emL47+M8LK6Uo43UkrEGnzCMZgX4KRv389dAajaM9998
	 2rifFOxCdO3ML+zF2E3Cd5PgCXoMgOTVAjnz/jENJ/JtQQH6ktdakj9iv0btzb3q/fCbu
	 8ZZD80CxjIg+3ApvOTZVljQOZBCQQg8TRpdfQ+0FjYm7isgU6O6d5CogCy9j4wVeu7ib8
	 CyWO49tRIwef3OQC6C8VWL4uHxuGK7J9E2IMleGJhar1MurRp7ZjyUvk++eUadTNY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
	b=ZWHNa9GSSKyIs6nnsTfUY5rHUvc0dcFJQsEseVF3LTro5vCmRS2T3b7QjF9Pqmtmo00G
	 l7Cq7eEITH50Ohg2xFF55Y/bT7vkA5cuqcYBYTzE4a7w+Dp7gOTfzvcrnQ4rS7PB8DMlg
	 PlE352Q7PFIDu9bRSvf1UC1mhS3D3jKVSk1EwM8ImdK2fbIQDNsFbKDvw1WV92xBW5Ets
	 CvkIH69/LdLg3koVCpRrNDnI8gM+7WIu8Huk/UzPYEmCHLqxwkHrtmicJ/2FHo9g49yi1
	 XDMgfeNXA7XLud8Z1+4T+a2Wo0lQqM0UJLgpU4qQkCSw7pX0gtcWmPl59nXy/ocTM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQCn3bBt;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF66606A335
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF66606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQCn3bBt
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389f28bd89eso31771eec.3
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020659; x=1797625459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
        b=BQCn3bBtk+9kGH4zWNKEE+anEEyNkHma7ZaSu1V7ZSAxPn/JYVdyrL+12WhZTxJkj9
         7KDT/6/oAffxYCNY7o0rZmrlsmXpxVq+EjR+14ykhcNKLRRRNIv+EKDBUfwxyVFKyT2b
         RobUci7iKhKEr3Rn/4aK56rFvxNaMSFG5mpbNY7KL3pt0m2uIqVU5aVJcVzCTPGw+Mpk
         LhMCkHDYgmvkBEwS3uyV/HmvEC2NGVYG4PhjL+0QsQ4rGG1CWvEZDoKpti0n7UXXQwDV
         HIhK5yOliLpuimz7ekr3tZvF8EbuZGhK86BP56bJ9Git1LUMws4vcpDC0oMQrCWL4Wo6
         bLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020659; x=1797625459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
        b=j8xqeRdFVmXNEA0xFRTaV5mSis3oVuYBnzr06sv2/Rp4r/HZfOs658POESMc0dv6lP
         DzXEUOnQuM+FD4mwYl9v08ceAag9KudzP+2WUMEOmin6HOZ+Zb6wJQnlbK2RQ7YRPljN
         WIyR358eTkWGY6RB4SlJcJ1iEusnPgoLySVvknzmEbHExNIr1XHs5+L/oDebVHhx+HXy
         o5swkq+jAlpbZmSdSvhAz3qHdtDX6HwTrgvTXHvoynlyXsWpBPsSBF8Uh6g4WgodlkRW
         AqIvJDc+rBKMuqK74LEqz5Tmr2708xHLL7fYoXKWkbCK5C/wTh47lDg/f6B/UWWdLwwo
         x71w==
X-Forwarded-Encrypted: i=1; AL+hErEnQWTca+g9jQRDF80Gdlt192lPXTcHIeqfiDx+hq1vmI7UwQXXYkpPBfeQ6lvddnW41xEE58HtLdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ9xo5yG0YqKTy7oKHK9GF1/J+kTqlfgyt6ZzKgoLj9i0wYtkw
	9tvrfJC+p1VyGED77uBWl025foGiT132exvd3jh3RDGBZF1Z5y1+MnVa
X-Gm-Gg: AZFdTZcHgIK/6RiiCgaoGouak25e+nA49QHumKxxw1zCfxubZ0cs82jI4GgIJKLf3b5
	IeIX9KEhAaLfzi1eNaODA5BH4+cV7Kbi2QzsH1UocKc2xuP9KzOhVzPAifspInSaaBfOHkKoL/d
	62Q2C0Z67gG+SmMmAoMqai/r/M3FusE7UyaTS89RVYFRPaB3qVjMHvgNgzt/Waf/8z6PplJkihE
	NM2K2k9xLgDG5/fP0LJfrR/hA651iftzuREpYCRqLGp5uDIzfv9F9Vp+mt4jf3RFTgrF1LsuJcq
	BIJ7e2i2l7X/Glq+lFyUmSUermDYRBSaJK2yj3Xoq7AG0B8B5VoHMdhpXxWdZiV5TYrO2Gf2dCk
	w5pb1LAuy9nbU2OWHzNH8cG61jSsBq/gl7DC82046VAI5clqbxuG5fJmUQZ/MPTxrlp/iaeoFNF
	I4f5N54cTwY2t1Q2ojL1lwMxgV6cQpf9Qmv4Z5OzYkM0EQ8U20KyCzliJ2lBkIUBZ5GGyhH/7ts
	keQ4xQaO9/kPGc3cjOUk6XHfRB73X4UsNJ0L//8+hPHeJwItjFdDjDMYGu9rs2CSV6ShFiWdvfu
	wAebhZ40f1f2HCFQyHNtrEG2WNy5QlcPqWtbemnAkZAKQkHf6KuAwOZ5L+Y0z/PRPQGCWgFgSly
	Wll53iuxvGJNo1cAxNV0thFSXdAVH3pxHjW8xCUUj8S4EWYLR04kuzLh4osIJSbGUXcl4Bpaczn
	XeE9WqTID5sg==
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr160116eec.0.1797020658641;
        Fri, 11 Dec 2026 12:24:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f39137a0sm678826eec.11.2026.12.11.12.24.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:24:18 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH 2/2] iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:53:27 +0530
Message-ID: <20261211202328.70660-2-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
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

tmp007_read_raw() takes the conversion-rate field (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp007_avgs[], a table of five rows. The field is three bits wide,
so a chip that holds 5, 6 or 7 there sends a read of sampling_frequency
past the end of the table, and sysfs reports whatever follows it.

Return -EINVAL for a rate the table does not describe.

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix: the
file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 948b707df8d2 ("iio:temperature: Add support for TI TMP007 sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp007.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp007.c b/drivers/iio/temperature/tmp007.c
index 4e743424f..32a399875 100644
--- a/drivers/iio/temperature/tmp007.c
+++ b/drivers/iio/temperature/tmp007.c
@@ -133,6 +133,8 @@ static int tmp007_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		conv_rate = (data->config & TMP007_CONFIG_CR_MASK)
 				>> TMP007_CONFIG_CR_SHIFT;
+		if (conv_rate >= ARRAY_SIZE(tmp007_avgs))
+			return -EINVAL;
 		*val = tmp007_avgs[conv_rate][0];
 		*val2 = tmp007_avgs[conv_rate][1];
 
-- 
2.55.0

