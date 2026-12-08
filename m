Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=ZEmhmfQ+C/NxzULliKvYEE7wyN6vENOqkhvCWruZR21ZsgdT+nQ+5yzzeUHCccZeDQ7C
	 LWbACU87DXjn27JRnnbV120UJIConsepFr2HoolCleKSuZj32m9avKTepDl64s2rAYEWg
	 aYZT/VMTgnnS5ZzBzMirHiKeKnSfXGZWBwxA5FlvOWin7JLIBEVAA9raIEmrdVWTkQ7kH
	 teolegGkLxKf5F6FtjQG7PGfO0GSMoXlo7LUpoOyuSKA/7A+50j7DP/TFV+LC4hsHN1D7
	 qj7jJwkqIciHJm6f3eZhGKsb3Pz1intuqynnfHeObWIh1vsctKoRLWWMyG2oTGn4Hig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=visHMDK2w+h/kIdHigigtu91Sv74rs6F9yMp4GVugjaEQ6UxUNsfHKWUtCgnSsj9XypF
	 rervouOB21yOdVaxsFHCEsurIIoQssSoxCGAcCUBa95MX4M9eeOcKjEQL6yQxsOCzZZYW
	 jBUVZL3AkjVyfR3Qqoat8zEdvGU0/ujCEoak4O+XqPQFsq8XfXC8Y5fEOeUNRW6n4owmo
	 6UtL755RvZd2oPGD9S2p9PljAAJq3K/hxmPnI3j2uF5c53Ey3dPRY2jfxX9xGzEr28rQk
	 wsDMsbvI5KE0+7JTOBvNid924a3X+g1JE+ZqNJwx+zzLscmiXEBTWNV0Yt370LSDB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7518F606A338
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7518F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso7682446eec.0
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=lkt2kA8pxNT9iF5r+nQTI4o5uih2jirttFVeKRLlHverUlhS9B6S/V0ftF6yI1flW9
         s5ySOf4hy2xjLqBaSd80RBzc4oWwE933Svc3X5alJHFdlJDtC83Lhy4QiWy45+D9OwzK
         NJYfGXqh8REOBiDl0v7+xIaTtCdr7yED4xoGuqES+RACj/KdS6FDFJkFOPVrN3yIvebz
         hM7NKx/7wiEa5aOMcW2JoYRLFrxTPl+CcZdpq/17NTF9We7YGqZrSn8sToOOMtJdZbDJ
         sWGEsMs1bAxW+oClMMwMyz0t+Wu1+2I0Ikoi1WKOyOnQRxYV0bXZS+g2K63WlR1Y7FZB
         I/FQ==
X-Forwarded-Encrypted: i=1; AL+hErGTdPOIkmIKqYbnbi/vu3ZizRsccX2p1yzkRdrAFtNxB26wsp2FEhqvh35JsfHG0DMX/FYxHqcSLaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHucprN32Ymw5PbgaWyN4DyTpcc9hGL/u4vgejh2NQnbiUVPFot
	ky5rb8d4NEMt9UiyVhemUpJRyeKkds4Y2vo7HQKkkR5EvyXhlqFJUnU=
X-Gm-Gg: AZFdTZfn0LMltgn80xLhXRCfAb1M+DsfM3oSkoCgmcQ7LzSSpzfgjG453j86mVaUuZS
	kl3NFgELDWSbyurM6ykpkFGYMGuZcBadq2djKeo7kl747Fop1HX/ijY0/eHZN3errSCYq2nV0wQ
	g71cyM8BaYT4CAENJL0Yy2Rh7+WMhVAAISB241OaQKcuRFqJV6ELj0Q40OjckqiB88IU3ej3+iW
	vgZ/dvO1drHDHZt8oAHmXPBuM8sY8yd32jXsvl1fTyPfrV/TgPrLV++nfKy9ZkyoscI6Ag87FW/
	MPOg7UkyfJ6Ful+bC+jqn119hXg60ihriBUHeXk0lC7MVLLxqaWN3maeZVUJ2iFpfi/f9j00CLi
	7wTsN5wIq4G7HB7cW4b2O02SkFaNP06xnotg2k/sUncKEdgU2lQI4y5PODYVJkG6k0PrytQSupJ
	ybolCYX1TQBYugtZ2ZG+BVvRIn4AT8tiyUcbYOiqbjy+0ix5/hCjB8s9hgTlWApctJ9g78jh31t
	cONfRQjDyrB0FHfIOUtuEb83PZUm9t6vBeR9v3WBQHILfn4eXlX8mWw2FHReGJghwGGbU/uaYfM
	W/81j5eqMW2rHaCmbtEKUFwrG80G330rf9+6oddmWem4FKYKaxLw1TYdV/7WaQajUQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
