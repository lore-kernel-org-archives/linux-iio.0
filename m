Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316817;
	b=QFo0w6Drbd1vdrR+jJuCXgJzm5+FpKqhWNq39k3FK2uHz+Uz9Si4XXMOpsfLLQj1EAHH
	 qFX13BvAMR43aSwzXdtwTL2iKPSeZ2xY11i/6Tz+EW/LVzC5srdIYZLfmalNdoGsp4pg0
	 RxMGJ4vYpTlaCaGkXFgSAMi1wQhERYdmRWLpd8XxQDWCZ5DEZoN2kpnfqIZOnmi3EolkK
	 xFcXyzYOaFaOPvLBbHKwMZ/0Xy+w8BbytO+DiL5gLZ8OPFR22bNu99zbhTOomdGpMKReD
	 bkytMyUQ63fC1MvsVRW48cXq8A843beLXsu0ar66ADZ0/nRULq629JpwCS/NFNrDrxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7oTgTKTDjUy+3SdqeA8qxLs4VSxCl9FkjqdNjNGbOhg=;
	b=AW1cGnUh8TCkO4hDArvTbnI9g2r8JbvMNZTYj9F11n/VP1roGczkgct50lFmJpBvZZyc
	 imL+vnOzvkDLytYnajrM1mznU3iaiJ70JbXcLYp1PumQ/mHHylMKbMzmyD6qqvQjCW9y3
	 ylGrOKFQ/QPAlWtNFKo6IK/nJXGMwNULpJPlZjQvwUG2lz6pEEuN3risMMuhZAvgyXxlL
	 rOjrC8VE3Td9XinxRFYDKjDuXLyRODPE6k+SbQa2A8leE0QQlKi6nJAgaNG4j94hnLak3
	 oRyn0nBxWKX7b8m5dthUxIsGe41p4kQ4uFTJuujExEXKtKFuDZ16yN6Ejr5LyuKfbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3XGeEoh;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AEE606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3XGeEoh
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so25081b3a.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316816; x=1796921616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oTgTKTDjUy+3SdqeA8qxLs4VSxCl9FkjqdNjNGbOhg=;
        b=k3XGeEoh/HuRvp/VDEnpUiWFfXhMx1HkAvFjNW4TTrMIlenwrErbDcHFeQwB+u9ptl
         VHl6suGfN2k2YaxCUc59tmhNK0hQIrwaDvOd1YqCIwIRFL8ofMcE7qUsnl+f8UCu8F/4
         t+n5058zAxXGbhBEFgWEv1cP81X5fne6q+D0eD1RDfiH1HGQQNhMWQh6YP9Oh1PiGvIF
         oopfOcxMNNk+LZWzPJlEP5L9ewcv2xCcxCXKpCMi+Bo8AWkBB1ehV2K1NQOJBA/mzQhx
         n3FSTp9BBpNEjTaefcZOl/2yKrLBRoGoWQZrF41/7vOADyQOGQDxJptK9DmIigxAXBPy
         tD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316816; x=1796921616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oTgTKTDjUy+3SdqeA8qxLs4VSxCl9FkjqdNjNGbOhg=;
        b=AzVxbv3ALrJ6l4MAKThvLkVZFe0hgax4Je+aVrWcXU2S1Bv44Zya7GjfVXDpuKkj1e
         nSdciSpvdmwnCCjVNx1zPBQr2vvE3ph2NCD7qAgdczxg3tX/gkl3t2G4IFv5gOJZJD0P
         SIsNYC3FKDvZnGATdCIflyTbXn+jMJGus47NY5mv6ZFaOSaDZXNlN9QdVegA/dIOMrec
         qqOBJjk1dFDnkE15MQg+3DD4G/QEF3dc5IcP7HtVreFD4+97HAM9xdVKMNdRZ69SfyTe
         F7VQfVl+mScx8cCgQeyewvmwFo3Vh6nuX4SQzmX4UzpICvWFP5iEH7qikln0EDc0nVOX
         4vbA==
X-Gm-Message-State: APuU4Z+OnVljx5MVQtLlsl4ml3s61+3TXSwJHULFBh5/tYzh52oqGSW/
	tEgHpX/83rdZ5Yt4miUZPbfV/cb108AsD3zJiiFqbWfBkG72WD3Bp1yZ
X-Gm-Gg: AZFdTZfWhv780ZLfr6owCnvNwpTU1e/ZZMiTbAf3LpDr8kj4j3fqbK9nvKxamIjyduq
	UG9S6ra3WW0lIyhVb7G8ycaaoBv6bxsZelceqhV04Hb783LsODQSxeO0U6/G/RVunbTAyNCmwXF
	zOklooHAC4TPgu3gE7xlRJ7a2A+m77yXmf/KppRxhUz3Kd2jejjSqEgW2aYDATfL+y1X3DY4ox5
	E7KrJeFaphNlmRGk9Q3wxkvMKGvp0cmkt6iKo8resNQyz+0lSga6g/Iq+as0Iz3OjJfnp48u5XA
	qMJSf9od8jU5kPNtvLa++DoIRzW9X/vWXAGpjubRtWm9bHnPdO1QArtsmvmu3SX/23fXTLuCieP
	Bhm020E4aXkCrLVUeUownrAwe7o8SZg4E69Yzy4GDOqpgKI8PD2i37qQ465tvXsT7HWKYR+sQnl
	RNuAD2sWSJ//qE7qAyrALK/dr7X4I36Snj6rE5zquhwc7pZIAdAqkZ8BCJhr+rKfQ+xMBbrhav5
	iCl00XONcB0gNB9Y/6Vk2h89O5pbA96f25B6ZlNhkSTFoBwtWZMFdhwusDRzT6zFoub1SR3YNtU
	B2KggKfAdmx8Z+SwY/0GlJQ6FyBYl52wsj58ah5n
X-Received: by 2002:a17:90b:35c2:b0:3b3:cf61:dc65 with SMTP id 98e67ed59e1d1-3b41c8debf5mr42196687a91.23.1796316815853;
        Thu, 03 Dec 2026 08:53:35 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:35 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 0/3] iio: light: cm3232: fix remove ordering, locking and calibscale validation
Date: Thu,  3 Dec 2026 16:52:51 +0000
Message-ID: <20261203165254.135545-1-vineet789thakran@gmail.com>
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
   turn it back on.
2. Nothing serializes the read-modify-write of the cached command
   register (and calibscale) between read_raw(), write_raw(), suspend
   and resume.
3. in_illuminance_calibscale accepts zero, negative and fractional
   values, which give meaningless lux readings.

Patch 2 uses guard() and devm_mutex_init(), so older stable trees will
need a manual backport of it.

The series is compile-tested only (W=1, sparse, checkpatch --strict);
I don't have CM3232 hardware to test on.

Vineet Thakran (3):
  iio: light: cm3232: unregister the device before powering it down
  iio: light: cm3232: serialize access to the cached command register
  iio: light: cm3232: reject invalid calibscale values

 drivers/iio/light/cm3232.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

