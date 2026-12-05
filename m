Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462345;
	b=VGg/eQrF5NFlphQTWWZQA96Nds6dyUOYCPjPt9HUv3jYZ4rqVQnRg8zT0YU6S+JtJeSX
	 VUio4hAKX6kTde+3gZ4QFWLNCyOjGBsdh/kryy6rh6mm3Q058EYMmH8H2s2Vtuw4+0Lgb
	 14LEIW+xKugbD6ai5bKUe27pdxdIie+pFo8Lu+x+zXPkgL/3yvlymkPn7GP3mN8lpFnYD
	 mVwY2CiAFv/gDPlGvHgZfWwwBhwsYrAVSBI0263cjUifstrBIBcUufucMM3w5spi/aGhm
	 3bixoz9STJ6MfePhaakk3dSMUg/pgqCUwF9X7hMNHP0lxwlKF8dBrFH16BcD9UfAiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
	b=kGlJ1sq3nFARW7NjAoRWu64EhTNHJRblrQz3pEWOpAz0gbEYq8nNSXiErwTNbKPXePyJ
	 9pK6dZKDm/kY6YhVbsNFXIwZkHT1YY3EkuzSrMQxfVTC2uDsq+4WCWaOoMZLfQaCWKJZl
	 x8PLXwR1sMhfLElCS6ydLGehbIdM0vDe7Ls9EvwW1LoD3cBGw40BFy5ZTFcuw8DaVbMoW
	 rhhGn2TGqRI81uuvEiPwrUNgm6/fIUsz3G/AivAO70rqfjXRow7XMXyc7Bi+kRlZnP/Mp
	 CzW4g9teRiJk85RW4GAlgcwQeKqZpuBjaWqkNBvYCXyqSWiucriPJgVnanaH9hcZOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXja8KM0;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7062606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7062606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXja8KM0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387504e1934so1891422eec.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462344; x=1797067144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
        b=bXja8KM0fylr0YWCVa0z2n1Klf6wV+NserNE1Q9070ylWPWGCx0UL8QAoYkqNXosox
         kEx7mANiuNxiNgq3BynNY2o0b49FNEW+22gY4dP0g+p5Kgfw9CktXJpQB4l/EZd82T+/
         W1A5kfQc2EWGhAtMOHreXuM4hms3dJfobLv41UTzTkPgstyzpVHUR8RfLQgw4QZ9vlOD
         tZUem3bP62bg2ifm/bVVcrEn7sVo3s/kcxBbYpslgdB//+NT91rAg4rq8lquYxUi9Nb/
         RbQf2CifEcmFR/Z1WM09jbPVSaT9WnXSTmepYuHVs6J9AaqzmP2eo00QESGVvKW4vtHE
         OpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462344; x=1797067144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
        b=opoIDDPoeGiPDr2da8vWwXv7fDUWyu8UUQE1lFpM+v4kWzpSe8fwSmsemFVD2UApa8
         a3dPXhFRIEXQvslOSuOY34v7XDhQksXR14RrikhlAe+RoXtp/z02qnH9OP2wxfDezDST
         9hbvqDCA44dg/+zjGWZhvJ+uAxsQrcXt03EhOngVdRAh6BuqwQ4qJvYIx8oHiqUPR4b3
         yprSYI/Isf+ki3+W6CYzYhENh+xzdqf5m7obAvReenqMm2xZBp2ys3j4UKkJvqaxhIS5
         vB/S5JKAFVOQkeXcYhUQrgNYsHrPICkKCqw72tIId4gDhEdW9NSXO/1DBrH3TlgVRZAU
         SWlQ==
X-Forwarded-Encrypted: i=1; AL+hErEIgZflyTdgMx1GUpTBYN0ojSZ5sCDHvRuDGSzQTMOLBr/5aWuvCqJK614yh5fOWDH1O8e8tTc2UMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYBwiJS0gCwdsGDDSwJX7rqCVy0jxQrqiUVxA7VJa+RwYzYOoE
	O9Vc45DOi/j/Cw9dk/50T0+2CQ6bZl7b6YOGwW5KGcE4rPuJEJx9CfOIQJlBs0spFYk=
X-Gm-Gg: AZFdTZdWUl5f6zsLu4WRYUfQIykU6dOsWx5/7OCRP0gvkIltCkoRBMb3Oj/bv7gTb+Q
	A6xPF8OVZqyKBffsiggCa0J7uSM9LOWjREJO2eGx1goKNczEuhSvdTz2PqHMaVI4aAuM1xfSaUC
	UYVoxEEkdyN5GSEIM2lD1Jb5YEBEl/bj8vlqXCuMW/KKnFoeGYPlVKyx/qNjhgL7Cz9ldXuoBei
	FuvyU5JezmIT4gM7iOrNGs1GWbOPHj23JUtFXwC2HT4INCYxsdtQEzpmvF5sSkdPe8cy+UpjTQj
	mgV2BjFN0VrucT36W+V2EH/upOKnBI/xuKJrxYJdhB4UfWu8ZltR7Ibo2NwHYOGbovHHg140YxI
	5oiiALgT8IFq1msCragqRoDXpxKHlMrQiNQBt0D2Sg2o+lqa3olzMjh25LD/UkbuefaVaNsF2UZ
	KdthmouZGKTOX94lUxBSl0gucdMjEvuLj0T3ixJTihKQzXN1+DRYU2MGKyOpdrerNkgvlbelrLe
	1O6ZXGIBApNOZWloH+fqHxykcFdXNa5ah6RIN0HSdcGLXP120je7w6F4DMshejCAPp+gpB2jGth
	ys2H6XLocnT10Qg8gFtstvyLwB1xlsT8Hz6viymu+xMSm6OCC8YipHIUv1NQOwQXkY6UciuOi7u
	/MaPYJJn3TBaPjRLSSSKjAxvu/f3qugyoLArLX5SLSCydUa8L+Vel0+7QsMt1cn+VUP+bkvRgpP
	NQ6MLKK5irFihiDFog7mze3G/jWYy9mP2t3FHCPBGBoQ==
X-Received: by 2002:a05:7301:26:b0:387:5471:7088 with SMTP id 5a478bee46e88-387547170ffmr3879356eec.34.1796462343634;
        Sat, 05 Dec 2026 01:19:03 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm16795178eec.13.2026.12.05.01.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:03 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Sat,  5 Dec 2026 14:48:55 +0530
Message-ID: <20261205091856.59696-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205010555.77-1-shxzhaosr@163.com>
References: <20261205010555.77-1-shxzhaosr@163.com>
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

On Sat, Dec 05, 2026 at 09:05:55AM +0800, Shirong Zhao wrote:
> iio_write_channel_info() passes the parsed integer straight to
> write_raw(), so an unprivileged writer of the attribute can trigger this.

IIO sysfs attributes are created with mode 0200 for writing, so only
root can trigger it by default. Maybe just say "writing to the
attribute can trigger this".

> The hardware cannot sample below 1 kHz anyway, so reject anything smaller
> than HZ_PER_KHZ up front.

The driver only works in whole kHz (freq_khz), so that is a safer
reason to give than the hardware limit, unless the datasheet says so.

The fix itself looks right to me. Negative values were already
rejected by the existing upper-bound checks, since they become large
unsigned values. It applies to iio/testing, and checkpatch --strict
and a W=1 build are clean.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Not for this patch, but while reading the function: when freq_khz
does not divide 2048 (e.g. 3 kHz), the fractional part is written to
AD7779_REG_SRC_N_MSB/LSB, the same registers that were just given the
integer part, so it overwrites them:

	ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
			       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
	...
	ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
			       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));

From the register names I would expect this to go to
AD7779_REG_SRC_IF_MSB/LSB (0x62/0x63), which the driver defines but
never uses. I haven't checked it against the datasheet or on hardware,
so Nuno or Michael may know better.
