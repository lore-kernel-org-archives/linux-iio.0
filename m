Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268724;
	b=pCWuzPkXBZO3GPwjtABycJtvksxVXqWI2R8bmX1cmVHUUqmkS4xkw1O6nRYrQINlMri1
	 YUHWQk8yknpJdhhupOrQ6NS7EeUz6TseGeqW1F4fq6e7aP7DIG+mKopFPVxuRe/jRGGJf
	 Ls2os77gH3lVrQXOyc7szoCavx/O336zU4JTCdBh2wyHAPOpkDB7GzAGB/uuqLge/Uypd
	 Isa875kCnFV4YQK/G77o+VjpqyUXpvozzDfjColawHYZckS3j/9NwMM/QbSWr+q7+J1op
	 jV8h4nO/FoNmsqoQsSJ8NHBI4yb8q/KVs/LMk+CKVrrbxnGCPfcySxfumYUETTaub+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3zYvtPSZxZlP2yXIaHt/FKbxH405EaWjScpexhB2XOk=;
	b=ipz2lEyR/u7sM+BiJ8bTzJ5miA6+kFAvMordGPKUIVX+jV45lS1b1HnVJnJ0IiPl4Qni
	 NKdJUTgzwKmzLmuJ+X/q4Q/18WwRvfZd3oe0/RMiZzT2GpBjGWP1Gc6CwZM8CvhEJWLnj
	 BL+52t4V2LOBeBmSieMVpuB+6kAbh3rdSuKUF6XFZmH9gRtn1N0nfgac48I28Nc6rYSrl
	 ntXhjRHOq+92ChQA2T1ZAp35Vl0fVeUsMkl3eZRlAzGqRR/Iy3zXGlepU5nrk7MSbLwIp
	 ThosVMnvJdvxLfEpEJQqpqmhEP9Wya4jC5IXF+0ikj6iYF80SbClWUgQ8GvErU0iLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HC6ZbcAW;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69212606A689
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69212606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HC6ZbcAW
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bec1453ddso3907769eaf.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 09:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797268722; x=1797873522; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3zYvtPSZxZlP2yXIaHt/FKbxH405EaWjScpexhB2XOk=;
        b=HC6ZbcAWxTlOylqszsKdVUnRTCywf9g6Xa8NJ4YSox6x3CH4rFGW4nd/48suGzXH06
         ZFn3xmK99w3L/rJ0uYvp2AII/nHkVAVWpB9rWm7VWCYvXkPZhOgdXRxceXk/QunMGRFm
         wuXR5Eh3i1eyD9XIOrGs4RohgMQvhPGOogx68/jQhdQJTfXoBHTzuPV9ATxRDmRCBA6E
         n0ZyDiUpO9iDqrZZx569Z3Ru4iznznZr9aIDOZ5Lazw260tI5Sspquu1/n1hUeWejuz6
         hEtU7uSj7WcY7CqPKacmsR8Ut81YLeHRtgTebQfjEQmC2XusAMWo9zyAnM8C39kSpigL
         lEDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268722; x=1797873522;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3zYvtPSZxZlP2yXIaHt/FKbxH405EaWjScpexhB2XOk=;
        b=nDIEmx8Aicdop/ExAX6ilI06kWF/TG84YYl8/FJKxAR9seNfLNLRsPVQBv6O3x6zo4
         moLpiafNDGaubr10/hUZmC9wrYzk0IfBnWg2LhDQQ7qJKHWtXJmSLOLU3D6dCYn15aJj
         IQUVPkzeNKa0bqmOOTPHNRQKIoO9QRQBvSMkeuTEYd0WpmgO6JqndlipU+AaEMB0dlsR
         U8HOvdo4GD17DwSiMuMkAWScIw+SEzd2T08aiGgLEtvBLAX9WdbtuXOE3LAJytVD8aNv
         wkHzgAK57+Q5OHb4ZjFdml196YPCOqpAKSmaQYdrArdX4o+Z1IqlYaL6Ndk77th8mhrF
         GGNg==
X-Gm-Message-State: APuU4Z+rS/UC+nRkZHekZNWgONy8/benZyQS6BEZKmsr9unJrQJ9XF/3
	ixIaIMCjNQfbdH8/EU++jndYi7XPI/12XE2qYX3p3gGyjXc3wa3ocjTge4eDx8dcHXkFDRLIzR+
	Lwn/J
X-Gm-Gg: AZFdTZdhw/+MCKxdm9Bh+Pyyb4qVzfIxOSA+42/akoLOQ4G86CjO4Wr0T0NcFo16SA7
	4fsF28MWLLXu3/+s1LAt1T8WNJjKWNzwSUAyOjoxCXeab0E4lh//I9E7FtaaYjwCyKcEzSIMjh8
	wRULDuWwSRhzla+70D+5gIvr2Uvy5YRkEpN6qdNMDNT2gfjhbkdd6JOLJeg0K0bcPypxz23ES36
	mc92cSRcM6YOCoh6Al1RykFmHjseiCyYnsp7GulMCbISqckY0q900ay85x0g3an+09ZW4H2B6sH
	sCY5tudbOCA+mwaWVAooV1i23zyg2lzORWw/S+O7jJgPneVl0dWCvzW7lPE37Lom83ANPDtqG5C
	SIF3xcXtqU1aVfCt5qmbDL2jW35Qac7gcFua5MxpVHzsXJVigHSgmUInhz/ZY8v47UvnjzDtvrI
	1h7q3FFl0EQy4WbPBlLu8K7/t2CzLLi/F2ui1aVgoglG7w5Q2264zXaVKwL2sZZu1ZiOwiHhsrq
	KrVBgIhBCu5Sv+JGDpZqJ9zgz7hUd00VJrh+3XOL2uFK/r02yQ2O350/V86k7IEW72s4IErP7Gh
	OhCDkxkiWZ98uBQ4MiUbZLcik8eysTLqvepylibpxng9/9cV6ge+laI=
X-Received: by 2002:a05:6820:209:b0:716:e855:4ff2 with SMTP id 006d021491bc7-71c623b2c13mr6814103eaf.49.1797268722370;
        Mon, 14 Dec 2026 09:18:42 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm6348642a34.17.2026.12.14.09.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:41 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Subject: [PATCH v2 0/2] iio: adc: ti-ads1018: allow reading attributes
 while buffering
Date: Mon, 14 Dec 2026 11:18:16 -0600
Message-Id: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6CMBBFr0K6dkynRCCuvIdh0dIpjEEwbUEJ4
 e4WPIHLl/y891cRyDMFcc1W4WnmwOOQQJ0y0XR6aAnYJhZKqgIVSogM2gaUWIGO0Qd4d9wTmMm
 5ZBpaQONkfpGVNTIXSfPy5PhzJO71j8NkHtTE3bsvOg5x9MvxYcZ990duRkDQ0lWltFgWrrgZv
 fRsPJ2b8Snqbdu+TMlq8+UAAAA=
X-Change-ID: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1173; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=OFMvZLh3h4sFNXrsWYwndkow3lZsDr06EiLCWFDoEvQ=;
 b=kA0DAAoBwswgAf8Bj8AByyZiAGsgJOKhscIjLXJwd6JUOCtmDl3lj+WKSMNQcueR+emszAq6a
 YkBMwQAAQoAHRYhBOwY2Z5iDoPWnNhomMLMIAH/AY/ABQJrICTiAAoJEMLMIAH/AY/AI38H/1Ao
 xYyRhUgd99TPu3qQgrVzNiOeUJluM0U6oa5vSp+ntY7x8zI6jT9moTKWm0KqPj0+E93md21UyzH
 UapVJLlgAT0Oxo+lzkvzGbZ2gx0QL5yad2YdgmYTE/eAMELZirvhPb0wNYQwTwize8bO430bqjs
 WFSppZ5owau0Ta1Bw/uYTGsOJvJdPnpOQX6ivW0BH62xwEdZT2WhfTvvoaFPeVpsMOqoLbR+NB6
 HhVoeH2QLKyWpFgpW4qbqHmLpspB0g+YHCOXaqMzVOtvkL7IUZyWMW/1oht8oWeNz810c1joO11
 thXnxBANVk/PLAxKja+OL4fNkxqJ+5oPEzuBq3M=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Make it possible to read scale and sampling_frequency while buffered
capture is enabled. The first patch adds a driver lock for the cached
per-channel settings, which were only protected by the direct mode claim
until now. The second patch then only claims direct mode for raw reads.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
Changes in v2:
- New patch to add a mutex to protect chan_data, since reads of scale
  and sampling_frequency no longer claim direct mode.
- Link to v1: https://patch.msgid.link/20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6@baylibre.com

---
David Lechner (TI) (2):
      iio: adc: ti-ads1018: add a lock for chan_data
      iio: adc: ti-ads1018: allow reading attributes while buffering

 drivers/iio/adc/ti-ads1018.c | 71 ++++++++++++++++++++++++++++----------------
 1 file changed, 46 insertions(+), 25 deletions(-)
---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

