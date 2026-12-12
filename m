Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069841;
	b=lsYXjfO3xuAGwfQrH+gsCpMn1lmi5+x8GMbarOUjIdi75fQBSrWZjbtZWRlAIcOb6qO6
	 p5ABZEROnT1awYIYp1LWeBEIwcg+QuC4k9ThjetUuXYf3gV6Kksv0Sy2mmF+3EiKxGgLn
	 BsudgZVd0HO5rXQi0R9qBxEWEu3hFj8gRnoC/egN7J7DjfXAy9n8i332rEEhVWT8u1fCO
	 Sm0qCnWDDZn8YeWxe4f3D3//hTW7b6z6v6yH3NACDNs2H6SLT6DO2jRoDauQYLMtdMFbl
	 2HkZGEv4kx081nS8MGQLqIdkuCYim0Bnk7csfKElyg5h2KETOmOtr4IIltMKOLhs+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DzNzdyymw5ZRSoxLCRMTfnJxck0eJeyERc9EV6/my3A=;
	b=EZfUaz/TtsHqqwb8E228su/ZzxqRdHDafUiNITVhMotDiKEz1J/FO++xCA/ABAAh4t5Z
	 CFwx6qccQv9D7pPMyQmka4zds9+auFwdZzGXSEAfg6+lNdO8lqLDuGAEl+XwtBtiy28sp
	 AccSEMiKdVq8gRMZJeUYcZru3ObeWmLeFqP/VGCVcpxHXhBHChkmrfU9F+pBIU1tKlm8f
	 fVbXNTl4OJsC9layz58WDWMfwdYm/Wuq0N8BPPgzUGCmR2TeBIRAUbJdda3irdk7pj0Lq
	 LChjOxpzvfaTUx536ON4834NIdyMeF7BdyTU6sSVbSDfU0R7szYHe9o0nM3tFrxq82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVC5SEc7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B9C606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 10:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVC5SEc7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so2631200eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 02:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069840; x=1797674640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DzNzdyymw5ZRSoxLCRMTfnJxck0eJeyERc9EV6/my3A=;
        b=qVC5SEc7FYFM6PjvaWlXDW9qUboCLwpjEC7YD+LeHcx3KbA/HmdahHawd855t6uTUO
         UARn2sLS6SMmikRibm6iyQFRGTzc1wGANT/tMSvqZbC8jLLrF4xNIYzMcUyGubrMx4GJ
         tHvsPsZX6JILL4+IXsx7u4+JgYV17gE6/ylV/s7JxdTQWLdabxGIS2ad2LIi6+SnBMCT
         ZX6xiiY+afFgLT1+2bN+9aB8u8Snt+Fh6ZnpXfkSv1dugD3X/7mnSzt4ZYydKxC/OWRm
         jk7PJ7KxxBQXEZu12p3TDEnsDTdMlK9sGqaoQ4HFnbTmArQ3f9QZJ78ar7rh1nldy2d9
         HCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069840; x=1797674640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzNzdyymw5ZRSoxLCRMTfnJxck0eJeyERc9EV6/my3A=;
        b=Mi5f8pRFGYSRbR8lxdQ1ZUNzdyWjjlmaebgwI+nJOKH18GM5Ztox4VQFEcS0fuLHcm
         AT3HPlKtukOz5unAHoWNrgrQjOEvdrSls4MsGKlaxjDbumESBV0CUw7PeoCh/l35wjiv
         0/R03AHip9qCT5+HvU02xXJHXUjb0fcikbSnPWNtYm4Y9AER4s6zlXx38oKG8PWf9c58
         AZT+Er2eCUWDdNN9ghqQBpQbY7+qgufOcrnQHX8x4BCSsrFzakhp+55xf06aA/CVEa58
         OS+Z9hVsQ6wgax7JK1/r7iVJQ1YTyAyeh3jbCfbbQeyfCyN1XSayRTWiWY7sskY8hFzq
         J0Ig==
X-Gm-Message-State: AB4q+uGLgYHrA3RXbYsrTuOUSfsbS15Tr2/R4TW8NRddWbmsq5aWpWOb
	RLN9aElWVeP/drIy7fQ/C5xJ1h7w7Z+gIB3zOeLifxlMIOkHG1eyV7PP
X-Gm-Gg: AZFdTZd3va9LLYNVuueXWZmVcIAMT1TgDnAWYVyPLPAmdsE+gZH3nJCZUfLtH3arOF1
	tHh29khOAGQKhie1L+T/cHSzaU+V2hzgWXAaySSyXgUSSwd/l9jzdWZDQ+eWCrCFu9PUqglLDnZ
	Qva1C1fguhkppoq+iXGDoYC/SLuYDLESXiIrTWPjjn3jYPzuN66q0u68ji5ruILf/fqhErSbrIP
	cjq48FjamnJ2L+TSh1af0CJ2Sm5NLstQXTASW5X1xS3vCgJbY5SYWyf+dGKUlULnAaH3FPrguE1
	knghkRoh+M/hmj9E7RW7oo7m/ODBAvbh92QprfifcpIZ7ckwkn0seWyRCEZVb52ULUS9KNQT8iO
	rJNGDys0r+GSd3I6CUkAjouYnT5njrHgkXlRXYy2vDqJ9GXNLNm6eQLl75M/OgdsZVCSTjg+9mI
	mPn1+VJDjdtrKy9W094vF5G5oRNhm7nYgNl3ri0S6M/+RmyoGMiv9IE8H8hQ8RLGJm53FlaL3JX
	P6H/qx7idDGQjsb2203vga1ertD4+r1arC8/uuveOQXW2/NRg8T+7NEUCVlw7Mg7Sd10mjdvnQP
	RjozMuPUj3pq780uU5WfvW+SfPKDQoYzKvqr4kGw
X-Received: by 2002:a05:7300:7496:b0:389:a992:beeb with SMTP id 5a478bee46e88-389fc948884mr539925eec.14.1797069839907;
        Sat, 12 Dec 2026 02:03:59 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:59 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v3 0/3] iio: light: cm3232: fix power-down, locking and calibscale validation
Date: Sat, 12 Dec 2026 10:02:49 +0000
Message-ID: <20261212100252.119056-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes three bugs in the cm3232 ambient light sensor driver,
all present since the driver was added:

1. cm3232_remove() shuts the sensor down before unregistering the IIO
   device, so sysfs accesses in between can read a shut-down sensor or
   turn it back on. Also, a probe failure after the sensor was turned
   on leaves it powered on.
2. Nothing serializes the read-modify-write of the cached command
   register (and calibscale) between read_raw(), write_raw(), suspend
   and resume.
3. in_illuminance_calibscale accepts zero, negative and fractional
   values, which give meaningless lux readings.

Patch 2 uses guard() and devm_mutex_init(), so older stable trees will
need a manual backport of it.

The series is compile-tested only (W=1, sparse, checkpatch --strict);
I don't have CM3232 hardware to test on.

Changes in v3:
- Patch 1: power the sensor down with a devm action and use
  devm_iio_device_register() instead of reordering remove(). This also
  powers the sensor down when probe fails after turning it on.
  (Jonathan) New subject. Joshua's Reviewed-by dropped because the
  patch was rewritten.
- Patch 3: check val2 != 0. Return -EINVAL for a fractional part and
  -ERANGE for a value that is zero or negative. (Jonathan, Andy,
  sashiko)
- Link to v2: https://lore.kernel.org/linux-iio/20261205095909.47225-1-vineet789thakran@gmail.com/

Changes in v2:
- Patch 1: add Joshua's Reviewed-by
- Patch 3: use explicit comparisons in the calibscale check (Andy)
- Patch 3: return -ERANGE instead of -EINVAL (Joshua)
- Link to v1: https://lore.kernel.org/linux-iio/20261203165254.135545-1-vineet789thakran@gmail.com/

Vineet Thakran (3):
  iio: light: cm3232: power down the sensor with a devm action
  iio: light: cm3232: serialize access to the cached command register
  iio: light: cm3232: reject invalid calibscale values

 drivers/iio/light/cm3232.c | 43 ++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 11 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

