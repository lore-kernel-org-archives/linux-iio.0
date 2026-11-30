Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050871;
	b=Ushbi0oztnwQS8HVA1vKw68sdqam2utv96zL+9ftD8aSRXi3LsjmZ+o2hv21sAComQfg
	 TnIlJIj/gjLt8IE6X0DvGagZMhyTxqmSCBEHZd+iPjE19HFeqNslRJa14W/fN9guGf5A0
	 oWOsqcrzKsram2Ly6fTCXQ0notALIRt8Y/HIrpDyM0W9tjrdO2GZ0YPJJulLPp8istoAH
	 VtNPeD4Is2E93rrUhgvhtJPMHkqvynttBgbjHo9ujk415XU21YdNyoz3L1qVOqWJ88H31
	 SENMzXPLUu6yt+IOjPJvdssAcRAV2Sl4LYkoH9ASWWI32KppWNcOnEOGnNUITIdqozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
	b=OGwvoN5/g1eVHSW0P39F9+7j//0mWM7v5Ybr2Ecg5gN+sjDNTDDl2BITQSmyHKNMwXVi
	 ojJMBVmZxwBoNEY9YCOrh19LY3MQqJSVsdZFfDdIJ4A440Jwn0DEYku78y42RTQrtFQrn
	 w/sqaCHajnB64NvnDR1JFkkjhnt1d0q+BC4Qv8Mat9vQS0em8FBskKA6woWx5v6RznQoH
	 zB9rbWZ8GYnjdC2pF7/HpV4iKT2re1M/MNtDptfewmnX34sYxiMsTXM0tUieLgd7m2eiG
	 CFY/zD90a+Sl4BI7tl1nDIF6awnVAt+U5LUOWP8i//et0NeL9ZMKmMoXzliCdPQ1cFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whnwScII;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EA8606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 15:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EA8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whnwScII
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so4266687c88.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 07:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050871; x=1796655671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
        b=whnwScIIvfAdG0JZK8mmMyOiJnZzdabZMElvflf+m3jxhDeqY1ukkJ+nOkSvPtGzjh
         +atCpvKlaGUtS5cvCjhf7GAE5N7KEQURe7p1NYH3NPBjDFpOinGGso19gn7GsDdobD7L
         ueXm4WTtEYZ6CBXyj/msXEFYZLl6jtwTXM59cxolkhixg/5vUvGS+y+SmuTTrscFKtWJ
         PHHbPIjTNTjKCe/j/6q78OiuXfyf6hterzVqLvpDohQy5qY2PVpzPs50gpmIyeXs7lhN
         ORP5WJ06WvnHSjbMS/wywQ/f9e/ll6zh9xYTXD+yxaHLYRkfR/Hhxk8G58ok7TJFKelU
         r8KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050871; x=1796655671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
        b=QYeHTkcrHY88DY204zj80WSVREnhBRDZ1FtHUsBMsDlS/ArtBdYPbToKuFmvpDBlZb
         LeZ+eJGlzgK7YV/jwfA4oaXdmNa46ifI/zVlNFNZpQZ4FnVrewaZSGn/iOZI/QGQlocy
         kqP5JS1I7FCan+2Zyro/Alq8uk8Bw49zo0rjrvSfWZ1tatxTEOOp+j6b6YDBkfoAXVIr
         SwsC4dSrJO4LDc59e8ZZ5wKacelNPqksV74BbskXzg05KiZDAC8+OKJpgUPZVOFbPD6c
         cK9o7GVWfOyZHb1r3AyvWIMRWkw6xzlYE3gYuqWEjbQ7YWKRU2s7lbAlBNBvKriwxBz7
         iQag==
X-Forwarded-Encrypted: i=1; AL+hErEu6YfoyuHuSJu9UAdoEO2Pp/Mg6sT+B+V5qpnK79OaVuDXvahMpldHGGhDMMGaXQpIBoyCK7fa/X8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QrQk8zikvJ30aQQzk8FAhUC4vK+XcLF0AmodCEK3pJmloE5q0
	9jHbmLDuECS0xzpq6djhsHZWTbkrnuRK4jVma/XT9nru5n3rFbY8b1Gb
X-Gm-Gg: AZFdTZfPvUWMJcKOJgRdcGvED2xLmyE9PyaGIEsFPRttBEaqgyS9OSgk+tS93jB7ey5
	1G1Xy3IWsXfAKQ/m8vjQOsVt7rguxRxgSS7UmbGp3d0mcnI/PFTe2qHx0+WcoIrDva7IAKIVfFl
	nWRadZUZVVut2S/IZm7k/eVlZR+ZlK3ZZRA9nlIGTKts4puq9L48R3y+WakY0thoPKFO6Zya56B
	iUL6BQJzO9c+jEHA+nSt63NG3YP51nYkeCst5h22JKbjAhU3LE2bvi4ho4o2U6MlmkrN1JKvVLS
	IJ6EZ3l7cfV5B6Gixy7Mj6g2s/na6IDqTqR8OFMOWCi22sS3yFV5MGDOaR2GZwy04xKXdxJN/45
	xUiKZ1WnpVazeM9nWrO+dL9nalWZWQMCDoDNH+p4i949YLR1MVPsb0A2i2+fF482C6tfGK1izoU
	dgSXTDPmkJpA2TcxWzYbodU3u2F/jJYb80ajPBWgArfkU4oOCvrO0MP1FuFbxBsZceTcfBEOBII
	5vSYDeUyUhTZ7P8+sIcltngBNU35XYxHA88mqdSZZgPp9L89RuiJKLsoMoz5uEJeQS8WYELZmjm
	HCpAOdFwH8xbsIPkOgWo/oodJaxELK2YkiAqCMjS975bwKqyPL3GDHNqdQSTPTrcCTogot0L/Wx
	DIj4LUkza0OxVvWjDwWeQELIuGMXSV8b591ji73SwzXO0ZlMmTYF0ukjX9rG5dgj3MjJ7E9adL3
	7YxvtNCclo2U06z66uHGi9abqL5kZZqLT0FDzyQ7I3W6tDwpZhjg8Gerdff6tCsts=
X-Received: by 2002:a05:701b:428a:20b0:1b5:1a0d:b544 with SMTP id a92af1059eb24-1b5568a145bmr35400189c88.7.1796050869739;
        Mon, 30 Nov 2026 07:01:09 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm119381397c88.14.2026.11.30.07.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:01:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org,
	git@amd.com,
	amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 2/3] iio: adc: versal-sysmon: validate temperature hysteresis
Date: Mon, 30 Nov 2026 20:30:59 +0530
Message-ID: <20261130150059.168916-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130101937.1022383-3-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com> <20261130101937.1022383-3-amit.kumar-mahapatra@amd.com>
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

On Mon, Nov 30, 2026 at 03:49:36PM +0530, Amit Kumar Mahapatra wrote:
> The hysteresis written through sysfs is only checked for being negative.
> A large value makes upper_mc - hysteresis in sysmon_update_temp_lower()
> overflow before it is clamped.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Not for this series: write_event_value() ignores val2, so with the
default IIO_VAL_INT_PLUS_MICRO format a hysteresis of -0.5 is accepted
as 0. Might be worth a separate follow-up rejecting val2 != 0, as
Jonathan suggested for sx9324 [1].

[1] https://lore.kernel.org/linux-iio/20261130003945.0afa767e@jic23-hlaptop/
