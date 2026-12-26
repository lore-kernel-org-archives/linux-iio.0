Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307299;
	b=dNv2aOfE/z6wjs9oMFVCb9E3XESlp6TfREm3nWNOcSkNzEjwDhlXBV5ipsbP6WwfpGL1
	 1lQw6WGUNXoNsBaqn+qpSjCRle1hXtM7wioLJm8cdkxxEx7WVHi+8BhS2OjQohjGbZaB8
	 Hub5g/ZMa5PsrE+/SmaHJ4YjcJxDK6AfX1qz9MhRvOwvq3v43/+sTalAXazCCk56aijFY
	 yGpZz0UbkSfChMBy0FnQTOVFgr00VRf8y2Iw4kauBDOU9qdqrh92BTl8G9uon3edhlz7p
	 OQ/C/ElMqo/YEj2xfpILWfDmOFWsCgG3WyyPhs9EXxkI0zXJTOu3uzCIReEaa5cLvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
	b=skTgjWtNQKoTFhSvXvM6bWNEtY5pH5x3VNkoU3jmxZPkgbJeq90aqQlDGv8bI+EbmD0A
	 kxBDd2VzUDaHFSS6/pvczNx5PMmYOR5HyP1mDNlaid1nVFZ+hqw/RKSXoGNqSOXlVxPAD
	 IQQc+1Z+zDABjPtuWU/JPqPBSfRnArGiPehUZUwcw7xtzkW+mFreIc7WGVeqTKBOnj17e
	 WZvq7r2azg1Rq9XneGCORmze/vKNJztM6l+OAm69yINwVME0dLka8FdQmmfZhs2JIG4O3
	 ivVk/O4XNqs8uQPhJ4vvdsdymSNfA/zSr1Wsv75YRmb3knRadKTEHz4GA3tz+QbliVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3FE606A321
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 17:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1325129f8f.0
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307297; x=1798912097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=fJ4H0HeFwJ97G77syk2DFffrLyqt7sXlWo4PqiNgOcrorvzRvaTlXPgP2z8FM6tk15
         rKRrz30LJdX1TOx93utYOXNJEeHEsvdAbaIlVMCDP1OqwMDYwBm0mClrGJbHbEq9VXH7
         XC4vFGjj/auVDEodiXDYqjXvp96adLmlFaQKQDueEAOXuGLJnaAR6CTm/FHH1SrcWgpE
         pKhKOTySIsW1Fk2JrKkJIHqhAuZvb1fSqD0FkLEnAAu3zrmOQ+g5ZuwvXWqptWauYDaO
         a5UiRodeEAdD6WS0B1CYeCwhC7To0KDDjwZ/Ild3C4VRhS4OrjSVb3but0koBMy6839s
         xBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307297; x=1798912097;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=LM4Tokvi+QdZeofGFR+1fi+TBQC8viKnzAnH8d3Q6l9z+VFpV/vItq1zWs00cGIRB/
         VaySYz+z5lBhKdfKWUdaZ4VAZr5KGVxKgsfxEEBNV8slWl4bHTuEHjmhhLUDd460KpHF
         kGUzX+iwozMl3r0CTLdchJDtBcZFzKRzSQc4pyapNq8B7qRJY9SOu2ifkglbqQrbssUM
         MWKVfNx1o8Tiol+392hYaqN/lp4jvRci9V5F2exnAnp9GLf2PGL8kuMcbf97gEVmg0it
         dDVd6M18quDDjCrbz0QaVDRvZnt5Rzo6FUY7Y92QC+ErsFvElaF8BqXB8qoPCJeXuieH
         9cNQ==
X-Forwarded-Encrypted: i=1; AL+hErEtJmxxoZbYSX8bThr0P7CzJUya5huE4jSeUy+tfB/140hQVXoikeXkaVHukzCMb2eP70D9Yjfjx9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmKLtKK7oBiqOPosKdE7M6mWeO1c7N5gLVH2W0KpsT06w7n9tS
	2f3nIkANovqgcNz8ElUCc57LqtOX5xAb/cOLPGNe5QnmHy58LZzWXx7/
X-Gm-Gg: AZFdTZerFFcYKurxf24gLcxI3NA6CEROzSpDFAskwpROH51bHLdacwIygOB75BplxVC
	CY/Sk9J5eIXdbSxN6KhRCUBVWnT0QnUZI8L6fCin6atTpxb0FpOhASlZziD5csysybpZ2M386lb
	6vQmNF1sP7hDtnq2DYfldUuyPwqh500KeZhmN+rd2PGmdxJC4/gclFb/S+WOMj/oBkmZ7FPFv5S
	aWMcmrw6Ak3kzGFL7XlWaxYx3HoIaav5lZP20mZL2pMYheika2lIc1oexZmMAcHx7SDqOJsFLC3
	oFn/ouhVfmyMsebb9mBbRlUrLLXOud/Tm+uHxb+8BkR2RCa0B8r1ago1oP/UGwslRYpocCuiBKE
	T9ONzc5VQL1bI9iFT2x17/8C5tuRUMPLcunV77/0VnoJMmfZ/lZvVif7why6zzCNYGEsLOsB/Yf
	Fl4P6ucXyfMj/GbJYk0kMz0TYB7WmnYNIJ6bfnRx9uUlS7Z+zPn/KVZLX+va8IGf5PWoMbX+rx4
	aJs+vgyOxgfCed+CBWZKNpEW+CcwjHD3kU+lG12dlbYSfzU/X8FvGJ4SinWCfiswpmgkuw6c1aT
	qUPYMi2IyTdD/5SYWXu5yINWp2yO7NiJK+QSGFCTIzbAitnJhUJ7sXGjbWOA6ffrQO+80Rfdpul
	oeR70U/Y+ahMWJ+M=
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr24961516f8f.19.1798307297199;
        Sat, 26 Dec 2026 09:48:17 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm43351206f8f.1.2026.12.26.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:48:16 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: srinivas.pandruvada@linux.intel.com
Cc: jic23@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Sat, 26 Dec 2026 18:47:49 +0100
Message-ID: <20261226174749.162652-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 10:16:49 -0800, Srinivas Pandruvada wrote:
> Suggestion: Use check_mul_overflow() (from <linux/overflow.h>) and
> return S32_MAX on overflow.

Good catch, I'll do that in v2. The wrapped product happens to always be
above S32_MAX, so the result is still right today, but the code
shouldn't rely on that.

> Please check this path if there is any side effect.

You're right again. From a quick look, it seems there could be some side
effects: the limit is saved from a readback, so it could be lost or stale
on resume, and it's no longer applied for unknown units or exponents
above 0. In v2 hid_sensor_limit_poll_value() will write and save it
itself again, as it did before this patch.

I'll return -EINVAL from the sensor hub in patch 1 too, as you suggested.
No hurry with the rest, I'll wait for your review before sending v2.

Thanks for the careful review, and happy holidays,
Ignacio
