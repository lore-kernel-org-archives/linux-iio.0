Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675235;
	b=oVyIzrHy1DuS+K2tUUZmhElhj++De94bWnLnIqlA5JE60wqDhcor/5GaMaK9XfENYAdo
	 nFucLY8P2C7JUX26/NVvdoshEfkxG2vXrGC2tVl+mMIWW3TTnqrMvE9eSFHn0NmaqQw3j
	 /AGNvMCneuxyIkyyoVcAIrdBMwQjRL8EUpDeYefAiAIXOrAJzIkFRxA8cWnNXsTWW2xWy
	 qA8f4JY5d7zQq7M1lOp2d1NoG4oQedi+0m/rW/uVeqEOapvysan1Z1hnKjsKXP5ahhKce
	 5BKQWfv9FkviWhE86ta6MG1DsmP+YGGiSwW5uuEb7bVttlB9C9t2ZgkfQx6I+/SsH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
	b=qWO9OCMQ6SU7BIQgkY8177UDQkkn78/4xRBXfYkKjmXcJFpL1gZNubv1nRfl90xYRXmM
	 xKzxf3s5DAbcIA0NsK1LoVpUbrSc30jagSQrG875qc92ztI8uOkD1K8cpw7IiJZd4qOTK
	 CUGMnvVp9vR8N0RoBwRfM8HVJC/hpxNoYtlP83orBM1fJYSGFlXSDxqdYWuxS+FT1XYiW
	 Oiu8tuBfGoYjbtE6Me8q4GvtFpiXyrItQmi3ZQuehcu/ASjhWP8lp5w8YDbOMIhwGZEF9
	 M9i2th575CdZk+/MQdn255lpvzPFaCzjMWKWc5nhscuO12hz2VQm9jzviSn9SnnEg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7C8606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56030093250so40835981cf.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 02:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675234; x=1798280034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=q6rElCve8zajUiC0AclL65Tf+GWKAgJs0ZNT2rdZVQni5NZwmiCAiaefZQWKL5FtW/
         3Lpygro1aBOtx3jwfeilBIKAZgEBk8iKK3vT5yn8JCw52o0pVRVkitUefUGpTNEWoZS/
         /rWltgGg61BiL1HZVSdCjcKx5Uoal6mGD3crjMekgu4q755nHEh9PDLtA3RXimo0Tk5s
         pKWISuvOtTIYfr+PlwZi5fFiff1CVgV4AHKsFDO3d5o5YH+t+vhw99UdYXtq3k4NXaLM
         kbVtY2xJa9zpNzZ3Ji/Xbf+UgUUYxywsJSb6+S6r9fm0TC049qoTuefIO+jp4wE2WeIW
         bFOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675234; x=1798280034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=yJwyMHep3bLwY/ZqafO9qcuzXAQgmkjD2eiSShxeOt/hY9SUrKVgbnDtYB9zKRrhXb
         OKbkdb+fl3aoXwaYc5hxo/hyF8gob0epHi7FU63NdG8KpY2sa/DlcLOeEHo7HjVLCzaw
         l3/Tx1UJ7B3AucrmG7g2eXLbE0RJ/xpCOwgqMTsjhIzmjSl5DvfbvnuEgbBRpzg3aQuP
         45Z84NOKpZjCuvLm9BOgnwTkyYUta65T4nz8NYypuBI+VIkLSzQkHiW82udNNWfDsAbe
         v4ixu8bH28rJyaM7jOoOwmN1Rdvgnk64tTMAf9+eY90dcS7Z0rC4H/PdbYFYLQxBy+vj
         JYHw==
X-Forwarded-Encrypted: i=1; AL+hErFx6ouNSGIWGr6zlGnI8+f5fZxPnMShE6gFAP9nBJ/TSdj2wf9NbD+qaCss23JcVXraUQKFrEv5P/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/YnQ1rGhcOlSZ58/yUzjxDXK9FczMZyBgrk/gRyIJTKG94MvR
	pouDsurc0PmRmzpwyQgL2mOIZ/yyEKv4qzs/FZPm1nWRbKiVArowzIAs
X-Gm-Gg: AZFdTZftUTL+iTqrjFZpHcpvYveQ66oWZKztHGT7lk3gGZlP+IUxoQU3fm7NiCcVFKm
	dQmkIhRj1ZLECgKBHmtQ9cs+F1IOabuDqSi06zQXAxpaNawpJ/bQzkipnmQdXWvwj9ZObjWn9mB
	DD/ddg/Pv/TPpuN4yhTWkCnn74cKnwPs0L7dOkST2GIKEHza14Lutj9iL8KRrccxcj8ylbgZqPb
	+5U/n7uJF4Hq4U3IKxwLEniPE/Tfv7Ao8wi8HO3eupNxo5m9OVSCVqy73VkJTxrhAPHZJwwYC79
	HScYNxocbm0QfPfK7CK8/QyupHDtWvl/mRFkCSmA81frJsRznkS52fdLj9CXbigHG6ydO88e9FC
	F2GT/zdr46HjhWL7DvRzDIrDRSxiBk3jf7ufCkT4NhvhWHCrBH+aYnVv/F6UczhZ5J7Fp6vQpvY
	e7Y9YU6R+eyNl+Njzad98ywRm3udGYFUilxD+lVQlKObCtSuKYvaOEwLFz089NTUfTxdehpAhSq
	6d5r8MiezxdYMOOm9Fg9Xbt6C/nhzjgl6Ry6JB7tWY/7g6guOYSL/VfyIpQZRPFjJ0/7ENvNk28
	ZdaAKo9PjfPy6kpuob9oJET4oY99/Q8bY4fWStXT0hf2vv9qkR38nE1fgZLEsJ5cUCk0NypAFAQ
	Qs5yEM7STf5pRQeBjKCKa7Q==
X-Received: by 2002:a05:622a:30b:b0:55c:bc0:63cc with SMTP id d75a77b69052e-5606c38e558mr15542521cf.6.1797675234125;
        Sat, 19 Dec 2026 02:13:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm12152961cf.27.2026.12.19.02.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)
Date: Sat, 19 Dec 2026 10:11:14 +0000
Message-ID: <20261219101114.407717-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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

Hi Guenter,

On Fri, Dec 18, 2026 at 10:46:27AM -0800, Guenter Roeck wrote:
> The hardware monitoring core supports HWMON_C_REGISTER_TZ to allow drivers
> using the with-info API to automatically register temperature sensors with
> the thermal subsystem. This series adds the analogous HWMON_C_REGISTER_IIO
> flag so hardware monitoring drivers can automatically register supported
> sensors with the Industrial I/O (IIO) subsystem.

Sorry, I am late to the party. I have a draft of HWMON_C_REGISTER_IIO
and was waiting for the SY7636A series to land before sending it.

It is much smaller (about 100 lines): it only registers the polled
inputs (temperature, voltage, current, humidity) as processed IIO
channels. I tested it on a PocketBook (Allwinner B288), where the e-ink
display driver reads the SY7636A panel temperature through
io-channels = <&pmic> before each update. That is all my use case
needs.

I am happy to post it if it is useful, or to test your next version on
the same hardware.

Thanks,
Pablo
