Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727386;
	b=tslMjr7Qv8BvVlCHn08m4lE26MZ240OsXiExnnkCWngTHaZVjvjC8E7Vigmgn52bkW0U
	 9zJbzZ/M82pQwO8rjRNAxVoyNh8fr07Z+UC4xQBPvIv0qqaHQVaeA/IQyEvEfjYxBwqla
	 Ai4W5DTvuzp+ooq1/+UrseUvjK2pD/twTmJ8HD1VUJVLWKlgc3HPeV4Jhi5By6vyVY/uH
	 V0Uw6KqDcYb6w1qLLPWfN22tKb/FfiP9l+jS5W1Iz1MJbq8KCm4t564LQMrnZF/w1PveJ
	 S7TC08p4TOZ21rHPXOS33c2xtloE8APhxICaTJ5kPYNOCdlPv17GTbiYabc3PrM2MWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
	b=d55En9LGk/6nsPR3Ce3K9jJcdSvhPz8xwjqwvYg7Tk7JXXQD0Qv+01LIimyO7ByBiQ8x
	 Uwx9GeSamM59aLS2jfedmtlscZZ2gE+dZXiGwvlckX5yymc56cq/Xu4t9TA84BYEN4Brs
	 Wmi+2NMM7TdxzbN5sypdJDSwaJDzMFbY6RcQiwl62xf54qV44vfpMn3YZDaTG5wv+PnD0
	 MrJ2HkXX/kfn8xuyhNO0S3TK5EOGzceJLf7s4jn7aAfa+zHNZ2ZevAS38Wkkctn2TzBqI
	 yY9sjSxV2KDcrwj/CMsa42d6kvuCKtOW38xXnmQmKuGGufmoRS72miq8wcd3Hm2enyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/BaYWIt";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF72606A33E
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF72606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/BaYWIt
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce41378f809so1187268a12.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727386; x=1798332186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=Z/BaYWItF5R1O+qFgAdYJwXKGmfECW9UP1cq27Qpx0ZOMGLzftjkuOmFY2eRBGGvfv
         3g5Luq7o5aQ9HTNvJ6k66NMJ80/PL+vPiwce4XaOmBrxwNJq9gZKJa09DZVCk/xFtgxD
         TJvHvKuq8eI6p8YhLwC2xxJ4oUrkfP7Pw7R6kVwKz0Fq91JuUX1uq8edJPBcbQ2Rynew
         2WALs6PGgwCqkZBB7oGj54po0mAt1/lHd1/7MYx2MyIvcii1PanaUPu6xcnMKxlvAM2Y
         gML44P30WnudUQ6C7II7pi9etvd4hLbmP0lc1DSdbIIMBS4nn581RvHkdcVDSbMTu/DN
         ZhPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727386; x=1798332186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=NLRcgLhcIQA9iks2aIbmPhQO6Aq3hdGLWZzXh4q6sZsQBnRUngWS0glPP6IxiO5Ukf
         nmfobzIT3gp0kzR/chZ80USnXiul/1a0Vh2BCpFZ0GgdJmrRQ+89GAw0RGHRmshjGzi8
         3AhBL6X/uTG77gxXmPNk/3H20SnsQCreIbWW9c+WXhkK+BpSzh7U6opOOgsycrdNS4Jw
         Ovllgu1KGqO6AfeNA5IJkVJPHGOzz6WPVCvDmCxpep0NliEUkmiiBAqs4m9mzgv1jyoj
         1kJWR3hbfp9s+wiE6jsaHv6gRb3N4veUtyJVxcXxQ7NJiy8Bk09Z+vwAvrNS4sjixGDa
         yZow==
X-Forwarded-Encrypted: i=1; AL+hErGJHrQYz/9/1AG1EJ6aUYdYpidoO+6RZ8D3LAdAOZSEFJlmSWwXR5T0+4NLZhrD7ZB76QsjQX9JKvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmLkqv6l9r0ClXsJHB8YP1s943IH+SolzYrawMxqTPZCONUiLi
	WSWqwUqAlBBeSZ61sFLXqAU8m9nB3bdnO6AwBVdCVq4B2AB9D17SqG/U
X-Gm-Gg: AZFdTZdfi1oSUCZNLmHlA/p2R8dsGb6KKQ3m93W7W3HWspLFMVPWRRyiYWOAr9wUIGJ
	txeNk28CMKw972kqO2I1nLY1CzUc5qqJeeL1IS4ttBDmUczo5IRiqaFIfij41yRMESxA8aErs1x
	IJRilqH9EQkmSAo1Ir0CbcAMRwqTSpAiTBp5pOV+Pfu2aO6tICHRBzrZqSsBre09wiGbWBJqBmZ
	FEH5W31EDFoRC/GpJ21qvi/iQV4vglXE56iweisOh/HNZQTEdl69oc+SRY1E4+d8bK/iHJPgTbp
	/PiGSEPmswNrFZN2GejnjNv8YLE8i5m0TbaGblH+pSkFIxBfDl0v2PMwDvfXwDQ9Q/mB4CLglw+
	6c2BsUw6/IK3xVRaxcQXnE9FnxhaLtwLwyKS7w/s8s2ldXsVMFiKKsQesv7ra2w5tHPw19wgIs0
	PMkJNXDhPFCFIp5WuJSBuhgNlX8BpX2p2Q11m1Nd/Fz096TJYabg4CAPtEX0eJ/a7eqa2qR8x4A
	fLmxqVg/yhVvZrB1STb8y5uoofkMsN/1MuOWF7QmYGhSTRX7EPCqXTYG8ht5IeeEIa6+gFmv6w/
	j1/guwSMT82pL+z39WtJ2SSEfEBim++Ufyvvs/RWBgw1yDiLLS+U5Dh5CybqNHilgFo8So6B5Ns
	wT+UUpz8FFBvfaSQ15DpadRdhPx9Q8wrWUtmDLcTEO2AQQeHq7jlOOFiaXbDEIpLo7g/66pqvoV
	J4a1+Kbk7NfWPzwPR7GreEGW8vYXfj3olRWmFWFpVuS5OCRlIagmP0VpEfnxsRamwwnJ07zIawK
	LYgHdKrzSE=
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id adf61e73a8af0-42cb679ab5amr2889888637.29.1797727385820;
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm529386a12.28.2026.12.19.16.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Bruce Robertson <brucer42@gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Sat, 19 Dec 2026 16:43:01 -0800
Message-ID: <20261220004301.57285-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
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

On Tue, Dec 01, 2026 at 23:55:06 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.

Back in July I offered to rebase my SMB347 charger port [1] onto this
series and report back, since unlike the AS5600 it writes. Sorry for
the delay; here is the report.

I applied patches 1/4 and 2/4 of v8 on their base (v7.4-rc4,
b6a9fa34ce41) and moved the SMB347 driver from my own SMBus helpers
to smbus_io(). Built for x86_64 with gcc, then bound against i2c-stub
in a virtme-ng guest:

 - try_read8(): the three power-supply properties (status, online,
   charge type) read back the values seeded into the stub.

 - try_update(): the config-unlock path does a read-modify-write of
   command register A. With the register seeded to 0x02, it reads
   0x82 after probe: the allow-write bit is set and the neighbouring
   bit is preserved.

So the write side works for a second driver.

The driver also needs the new Sync impl for I2cClient<Bound>: it
keeps a &I2cClient<Bound> in its driver data for the property
callbacks, and with that impl removed the build fails with E0277,
since Data must be Send.

Not covered: word access, a real adapter, and error paths (i2c-stub
does not NACK).

For patches 1/4 and 2/4:

Tested-by: Bruce Robertson <brucer42@gmail.com>

Bruce

[1] https://lore.kernel.org/all/20260708214738.25008-1-brucer42@gmail.com/
