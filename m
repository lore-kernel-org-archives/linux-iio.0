Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797091745;
	b=nqjIiQvTaUhorpMES5Sc+KxuW2QLnyx9a/sY3nbdtdonepn/swtQS67R0a4Hi9Md7Nkx
	 vAqs1YiFQaWqRrYCSqN30q1Rtb7IPzGZFEyGJoBSslSWyhYZrux9seOKsz+OtXiKy/15F
	 Lv5/Usw2fgIGUs6SqjSB+gLzrHD6gyjS5okneSAOQ1igdnT6rdp2HXoebDkZqGEAk5Vi4
	 CVJ2Z5tUdInhv+Pu7rcg4e/zhSZWiKsIco5fGX8369ExdeZfFUGhMuFf8sxpwdj0INM94
	 SbuTqI02c4+n+26OLFONvOo5FVNDMWhq3LwcwyGDTXXm0o4ueaI7NjbPOZW/lforxkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
	b=ZvARlEbljc7769IuAKK55aTSWFPknPd7Su8kqeyaFkyk2zOKI/cNnigs5IxwAVk7teHA
	 GN4d9Ap+p/wRGqQ/w2bXh/wtCs1oumj92RyUHMMxh/w8v3NpEMgpYHY3zfqEkId2zCv6/
	 cKRJdpKTAW3k+HLU7xuly1gPmgoEWH48wljAxx2+1k1jfBvNpV0nkAkcIX+rdidMYWO2s
	 DCDZWxv6CHj/aluuukNnln8T0zshYWfaL64As6AviCSK7fQ1p9UPSQL2UThg/N2YOBYdz
	 q8T4SrXVhaEK3cmKrs+YNFZAk7mRBm4YGRv1MNYc75uoRlf4keP+MeaDtc808tKKcbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAJe6YpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD044606A68B
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD044606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAJe6YpZ
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-998bf544bfeso47411241.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091744; cv=none;
        d=google.com; s=arc-20260327;
        b=EaCLbifTBxF965oxjLqiBaH87L8wfCTsCeYPUXLuSfb3YORj9o9+Mza3M3pCOaMDV+
         IuQDOU7mHWvLF6V3e5B7isndFOomB//oIgGu/9H+PrDn/s4YSgNgovQx5m5aexMDJ8Sy
         sVfpHnUaGMsEPx86725/SF78KpH7aOMF7+SmumiuoJHBHGEpmL2S/s3VmdOztgKSnra1
         ujrtLLaYaRdF3cIBdeQ2u4e4lu23/meLgAgdL08Q1XgIZ/Ryfj627lrjrZsp2lNjyPpa
         5k4fg7FqXt2SKJkQpTBtEQvg9Y5CJ8w1k2XI6SqSYEYMPivpQgL94IT4Ce06pIxTwXb+
         qkXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        fh=5brxKILkVl9UdWdteFPeMeknp4ZQUquW8XDzArd8JEI=;
        b=WtR8+l19kxax6nUYddsq+L0Gk+xSfYB0LAcUymtGrfsz0AflrD2uW4dLRfPbfu9cFP
         wgvc5TqUaXdBQnb80ue1C1Gy3KDGCguSVWNw3TAMuhnSTWv7IQ9lK6HpvbByi16N5rQn
         XGSbp0oK99JdCC2gaHJ9c0M/PwHQzQitxWyI92J/06PGMVPtsfSSA7UzaHEdhASSuZoL
         sfGuuDwTgOblNIf2Yb+g9PmLWHlOwqW0hcp1laGUfgTOKo//KHOJAJw90QXAfw9T9hzU
         8RuciBQeTX/m5WbWAZzcWPBGnnLDRlDrDSxSWFBC7a92KAJ3gC+Egmsgv9qoVXPVsBE/
         q+0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091744; x=1797696544; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        b=hAJe6YpZGsyMqjW9G6wbEjJu2KK+kHAg8aUSmGWv9LeNvo12GPGqI2WE37dZtnZxzc
         b8olc8cJn8qZ+60pG/bMz4lAPxw+XcbY5d9wcnm6mXmUa0QSu9KyqRF7j6dl7lTNCazZ
         Frl+fMPoKjEOArwJ4p9l0a/dxG+bKjkipGFbHvuBrOxTDK1pLPQ4qYgadqeVS2fP6jed
         8F/8VtKhOv9R2yfMkqO3ih7XKkoOT3NgPXhh+1Ye3XeCM08YGLwzU8OJmLBorB/knSiI
         kWqg6V4rwq7uiuGob4HEPJT+TYGmR5EmHK2PYK+tiFfO1eSCCKQousC0bCHpabUNLr9A
         B/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091744; x=1797696544;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        b=Jyzp0ZfNkN5Dv9T9vtBXxGEz73cmJ3lRhd0XvnzHC2b283cPB5U099UqBF9IZAAjJR
         DaVjPR7kOARDZII25wWpDwZQGFWS3iSjkP8CNORafKCsNa6rbtK28aSHzLfryIlj49Pr
         Nh1snRwcz70Y+w9DjJr5de2j7hOWZ7Cp0rJ9X1pVP13GfdjxH9qEUhF2ERwOCmd1QCOI
         Ie5Rf8bgMxLW0rzUUVWCC6cocd0cHz8J3vLhK41HD07V/3QGyIgYeRX5qcGUI9Xb4Syl
         hkZnc5KszhIiNvNgjODs2Of62B7eu49Aah1f5qSarma8Guv1zZimmHJS5FTtNxSRUaPf
         zYqw==
X-Forwarded-Encrypted: i=1; AL+hErFzy72HEFpeLHNB6dR5yVsKLZiGvQTHgBgnndrRw3qGdYW63WophJujYnggF1M0v6nEDo5Z6qzpvdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqWo+uEq5nFB5EXP2o3BzNrtXulH/J5VPZ6Gn4TIcUenERr2es
	i32lz8O+15hJIBlbVj7GHrvYi4EPpgAiOX34WOwTiKGJ3sztlPevRxAvvp0WZZjezB4fnj/j0Uw
	ROkpAYxow3ssbsBmzXRwmZuTMWCG0CCU=
X-Gm-Gg: AZFdTZetnt18em+9d3pfsAbmWxu5O39J/Poi3He/NQLj3ezgMVl6w/YUcAgQo/xGYxY
	J6Y/i6I8AQplhWJL+mEsGMM/W9EZ6yWOeUqtIrLykEXuAyuRjv8H/hFTb05VumP13dYQYdwo6Ln
	G6H7mwhMGgJmoJaQ+ntZD8s9In3+toRf7TqcgewJhxECwylEC27NDvmeeOzj6BQm61ElDTmXYvw
	buVjZ7i+/4pOGIUUoDwzI763yd40A8qSP9PWU77TEzelfxez/haq6Sd0e7514LDfxQ7/to0GF1E
	fI7BnpGq0t3oLVWu2qUxyYqM6GfS45OMT52dReBfbG9x5rA1VI+bCAuVK6mDJxRGKV6XSTRnG9n
	h/FKagrO54YOfcAqF9s93RrjIRLbXHPuv7qjufrEnygrloOlrAE3Fge+CF7kqQdiJ84c5xiBDVh
	+wrs4rzoJqGRbdMBQMtstf/EwiREzZvOUcKeJg1GMdS5kkHIfWMFk4DDO9T23QUGXSreNzupQMj
	wBa0lcB
X-Received: by 2002:a05:6102:a1db:20b0:7cc:174b:f7ca with SMTP id
 ada2fe7eead31-7db869ece45mr1270575137.0.1797091743487; Sat, 12 Dec 2026
 08:09:03 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com> <20261212005020.214e101e@jic23-hlaptop>
In-Reply-To: <20261212005020.214e101e@jic23-hlaptop>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:38:52 +0530
X-Gm-Features: Aa3M54qCTASW6eU7brUydHY1hcI9rV0bWbd2s8UU3S_vU5YpmrMsRFhjVWnlKRk
Message-ID: <CANGTaSrTmP9D70d6R-wj=+jtCM2XrZdtYUFbNt7Fc5=tQSOj2g@mail.gmail.com>
Subject: Re: [PATCH] iio: magnetometer: hmc5843: fix out-of-bounds read of sampling_frequency
To: Jonathan Cameron <jic23@kernel.org>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 06:20, Jonathan Cameron wrote:
> More relevant perhaps is this is the second fix for this bug this week and
> I've just review the other one.

Thanks, then I will drop this one in favour of the other fix.
