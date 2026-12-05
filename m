Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462349;
	b=aCd+bmHuQ0hMi2mKk6+fjsAjZqiOWxI2pYJWUWV1qjNaJjqsJuvpaCF9Ztio2VLvZkmr
	 MXGMNbnCIy718FWjkNywVksFQvUtq5185psWhdGIhJeEiipgkKs/sdpLjzokHieHxe7k0
	 iM9WcWLIGaauxG3F6XOCiLuc5nL/lIihArkYTmOGdjOzKn0zxWfso3ZZR+BBgEOqiLPIb
	 NxhLJYlLbG9dlppwHNZztyQljO3xwM++Vo74jzo47pdvUMx+v4I1rnTaV3X4xsv5TRCDj
	 VhHZ1BvUsmANDRi/5GBPAKwde3/z76I148r0iiAtQNXSUmKIVMVB6fjK7ESd3a96USA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
	b=LoNLF5NTq5SZytajKQeAxxyJ7xfaCaqvA8yffG5BZZdHN2ZYvWLd+dcoZ7QeJHypFbgm
	 UDTA6+yLaUz0YRvoI0dt873FGALEQan5/OJS45xeicmEYDXRx2smvtHacWrgIGOCsEI51
	 qIFM1Cp9AquPjZdNlNQyLHZKSHKQrmuRPe9AEwbNLj+CdtNH1xN2ggAXhvAx0zo9eZhrY
	 mrOSNGqkGJEbDGdTCs5KRGU656nno6yIxCneAYf6l2zyLUkMXvuqcTWTX+KZdBgiV1+42
	 i0puNC+fDKxBUwgXxk3Y/gsWiCQe7Fy1f127WzG0k5dVkDBE9DBVcgyynyQwhmViPdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCL1qKdt;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0ED606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCL1qKdt
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so195264eec.0
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462348; x=1797067148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
        b=MCL1qKdt1vKiGfT1OxPwN3Gvz+T+QoybYyif/tkFWq9Q4H/dFBhVZJ42P+658YWVcx
         a7MwXl/NjqAwCxwU4geJGXjAyb/Js+Zc2YCK0eM79M8rxHNBhA7C/00caTC8stl8UXtT
         8WKhmpU/ScXajQNUllYxDkdYmehdAqpCaIBMYTYf4J4lSJFwduuWWkaZnEcTL02/Xmjt
         FbNwKTRbIsKO25DPOK3VXxaRT13QVaRxKgyAE4nQRjYAjnRmZEDgeoeb1epxkNKov6Qw
         QogTC7EdZYsmO9tFbnimO2z/rYksrqOnUC6cbD6mxGsav/ZIoH5RDYL+1yJofCnxDKcF
         XkxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462348; x=1797067148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
        b=zQ7g1mLsVkX4j7/BL4Ejb5tUfs+74SbNtfERFVCym9CMdNeC5HokKfqeEzAeNcx+x0
         Dlc9O39aSaLNxKoTxqGf13AP3KiDpwQIIv5b5rtnV7OmRQGKo9SmFWa0X4CYXN6mbwL4
         iRDafiPUnRK0Wo8MDUQ8ut/5YtuR1HYCaTWzC4Q8iy9ulh1oGEvSVmZstC2tDL4YSmUB
         pQAuiuICOY7Of6E//rEV6pOzXYihtORt7uyEBQFVUu6GdFeVlXunceOl/9RsmEG42Glr
         AWlqyytDrWAsG2rxGMIpEFw3Tr33UUtImAa88zLjW6YKiheDjUQcoMCBbLzyxfeqsw7p
         3Glw==
X-Forwarded-Encrypted: i=1; AL+hErFdLg4T1TCSyVHWbpN8oB9Bg504DwVtKBmz+E4N7v2m7wGRkXi5I/e1z8nyw1xePfh6i+6Z9wPAtBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlWRRv4ib7Phc2ZW1+eD9klnxeqUI5zjh0n4Z+jKTI1+8k4RX5
	F0bQlaLkraHZ8nGuk6Jdo6F5xEQ4l2XFxThKFEZdaV02VMn6eA+Lr9Q5
X-Gm-Gg: AZFdTZcfyFl9yqV8/sxmYjAWU96nXqhlxHoXXrskY7pEdszbxKK6gZktX9Dt5UtbIqz
	GoFRX9XqVEk8clGCGDXXwaBssywnwK2qj8jPDpeCENFwlekGHhcHd1NgLzLqbYFIJ+55//pYQej
	B2F6VcIx6yfVCIJPm1paM7RsWu+CoIPa9h6vBd6nFRl9V7ubrk55XQKmGZHpPwaZ31cfT2Og20w
	EoqOpHobVEOqeMfNUqOmDv4OIRcg2oy/z0Gbnmg+daOBajdgP2VfKVQSEW9ynEGQAa6dvuEQ6jM
	yO01bIg8Tbu0wGuvUSMiCmhDU328HMPUB1HJm17g3BkaIpvggwfXmsAQ0pL8MWLVEHjMf4QyWdQ
	Agh+fRCuWyN5L0U+EVfgQd9jTel7fHkFqsD4QyVu/Op6JyorNOzSWQkjWIeCkJAskJvpLuqyTM4
	Pd3xxBVpKNPcomq2OrSEDlQVWbEjLCBVE4T3Wo11E16qng0h2nHgfM/2StZ7D2TQyJm7kYceAey
	JiOMPa/UlnAP+GeHp2ObK3KQb8kMi8JJaGnZNufIFCp8GdqpHic2dEqZvHdzywqRXRLkmIr/lQu
	74dU+GVAQLx6jGKvA0ibK7d4K3RMU5RPyhCUhYwVgqFv+F0x60veY7ew9X6CQ53/aMqNz3vPZjp
	pXhJvDdRWYXaTYaTkev1S/8Ioyp21mOl3YJA0RidwNC5eBCAjA0M5V+BORPaaWQFQf1OtkgY0J/
	5hlPIdjfLOyiNUj+IPBzdGuC+iuCvAjkW05hxSP9Ut/aqCe2g+bygCEI7dCQj2poA=
X-Received: by 2002:a05:7300:6789:b0:386:b826:3f9 with SMTP id 5a478bee46e88-387520e2571mr5029496eec.7.1796462347954;
        Sat, 05 Dec 2026 01:19:07 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm16795178eec.13.2026.12.05.01.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:07 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 0/7] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Sat,  5 Dec 2026 14:48:56 +0530
Message-ID: <20261205091856.59696-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

On Sat, Dec 05, 2026 at 12:57:20PM +0530, Punnay Sharma wrote:
> Four bug fixes for ad5933, plus three small patches from Andy's review
> of v1.

All seven apply in order to iio/testing, and checkpatch --strict and a
W=1 build are clean after each patch.

I checked the numbers in the commit messages: 32b5eecab0f2 did turn
(1 << 0) into test_bit(1, ...), 30000 Hz at a 500 kHz MCLK wraps to
about 14375 Hz, 15625 Hz gives exactly 2^24, and the 3.2 MHz and
320 kHz thresholds match the code formula. Restoring the settings on
any error in patch 5 is fine, since ad5933_i2c_write() only returns 0
or a negative error.

One nit on patch 7, which Jonathan can fix up or ignore: the two

	val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_4X) |

lines are 91 columns, and IIO prefers 80 where it stays readable.

For the series:

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
