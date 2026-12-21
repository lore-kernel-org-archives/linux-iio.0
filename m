Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845244;
	b=V4dJQnhdCyJHk0KY5u69ulGp32l5P3yyW/2udvbfAghnjJalD7ZmcA2SEb4ULmknXeAj
	 nwVliBR0hCLpXmxnYacs+eenlON0vGSxgc2ANSFMR1ouRKcnZkEtVWLgywR14cmgICniD
	 el5LoVKhHlILoA3qO4OwTRo59igvLrjGVc4AuWR1e9GYtq2+ZXVFd2wAwUeDACGBoETxC
	 +q9v9y2DRFBNlu5ek7yPFEnAEM7YDIDPhxqYndXw7UqN9sgCiyqYiD6KRvajcntoGBnTz
	 rWkTqaG3qBhK66Ht/ha4pJCXhhmv+kG6D2Xd04IAbs3BKHqNb++ynEXSAbxPvvZMcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
	b=tA90qExiIdQfjrzEh5c7SjZ0c6eOklxYTLa0Ihzewx9hGkXwMC5OO8pTegMYtbj/TfyI
	 MblCtHwDcyrzoHtu5urKBX3w/XpK0tUvHSSfLB8UqPz1RepQCVmChWKY89OtXEgNOsi2y
	 C/Mr62pOgqqaa3QPVqxNT0KEIYcl+bHIWK0bxjSv7RfgkGiNbcJy/h2t4ZzBZmigBiEgg
	 pZrgQyebFQsrYngkYlWl6C92A0P9ohrdk/JuSygccK0SsdPBuetIcf+/WwXm3ZnsqGYh5
	 X8jgWeAJYPAEqPw+eCptUmPbSCGpVmTcgPP6NM/vo10w/ZeQ2CiWhriQegTr98b5Rsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgq89dE9;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E95606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgq89dE9
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so5200999eec.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845244; x=1798450044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=Lgq89dE9ZkK8F1K2eSh8n6QgkQBWNT6bGPhBdRgWzGeBRAjk6ZyDXAiwrCI/OmLJNL
         goHrlG6vAMd2YkblHQ2SYy9FtUHgnHe+PX1ftXjszzD/Zly3ZYO5612Wz2mzJdRmlFnB
         7dFYvXCsJrFIylbFpmfTN2WwlRjbBtdq6FJT7Ce5RkK3yKhoqwboSuAH6dBIdl071vW8
         DwYFVgEjcOfBN97n/SoU9U/sSefe5AVLT7cEvvd2xD2JlMTOu8i4JY8GpGz9DdKLUONS
         6rmiw45W/FdHapDPokEL5QtmXKI1sLXQ7dxz86JoCQxru+qMlFggP/MwpzIlutSvE1Y3
         Kf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845244; x=1798450044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=0lednnSSmyxu75DVHAWwslqTk3iysD7QfRqQ0fdyeea0NK3ctzYVYRKgvdwfOGxR1h
         jYYiPpqWMsNXh9yKw68B24UrPD2x009eBzPpg4HaMh+z5spcuhGxTVsdEUjNIq+RL6qB
         mpvOT6j4ZW2YFSKm5aT6DoBVWNQ7tDEMRYNVEw/VP+oTXdSsRrDQeAVneG09gh199Qux
         NlumBLPxb3RJpswJhpETcsojCNKoB4+JvUNkOL/Soi0v+0c7FLwHYw/A0gSiSHSUMl0W
         zOIAf103Zh3Wep9Z5A3gcz5scg4uY1+LOpFhywokyOMo5OUb+IGtgJc0ch+sXabohduY
         u4Zw==
X-Forwarded-Encrypted: i=1; AL+hErFDTWEgmeJDMPk6pDyzVRz5jTtJ23GRNdC/JihgDhmEBfCIPvNvPAFJfuTF4WqG9TTWDzxJGP+dXME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNsnOWzICi3hqGFk2+eglNf2e1c9bkf4PRM6TO8/wbtKsWA6Fu
	t52pa7cAqhorgntN6Vd7kHkfzzOdfloEALLxXTDtWrbehw20uGiPEbG3
X-Gm-Gg: AZFdTZfZ/FrrsOwsWoCRznqeyoj2/dqbzVVSTAzTs/BRjaaYnHpX6c6BpE1jUo0GD+V
	Q+YJ+811j0gWC2QzSLmWTiUq8bWk3hwXbv5eIeRKueWK2yWzxk4yT+yq4xdvB52a96h8NjhZRj6
	SZfAypxzSlZ0IGcDQoQHtiHr01xxjK+3nb/7wwncJ4s4ecpVFoKcEHYwjSuHeIHOIzR8oSAz1lp
	87+3i8SYzWduUV4NXJrtYE/WCzjpdO1ECAW8CeALLnpfgHtRdHOCxFQ5FeSY85hLoHbG8vwDbHN
	GwHuVj+p0wAG3dLDS0gYtxKwRshUVoskq5e2pnU4iruhOQcO4VZkiZidImKKw0crxAUIBXUwqps
	9qQgWP/xS8Q6r5wOaga6t2djKclQWhPVOiDZyYQbDRZvgVhmzOrCVmTKdlC0oMsR7eqPfmNj0Qp
	oGQcF2a8c5fkhnuOgpyX6JzZuPnJj0hrd075H9UgBTQPfUN89Nzinl4DUkIWJV0BBNGuCU6ElNL
	Jp2thWJaZJiPtnAXwqLWUSlTPXj0OVtoub6v/pIMtfULxNXo77x4fZ68Eyo7JvGlcV9Jg+nJKPu
	7cx9mH+fTdHI5SoqWBhF6gSYRCNExxVK/eL5X8Z44genwPyAGgFBBGeCwXSq4Q==
X-Received: by 2002:a05:693c:884c:b0:38a:b822:b65b with SMTP id 5a478bee46e88-38ab822ba06mr3442354eec.0.1797845243652;
        Mon, 21 Dec 2026 01:27:23 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm22865410eec.27.2026.12.21.01.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:27:23 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: light: isl29018: reject negative and zero calibscale values
Date: Mon, 21 Dec 2026 09:27:17 +0000
Message-ID: <20261221092717.38131-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105245.237804-1-vineet789thakran@gmail.com>
References: <20261213105245.237804-1-vineet789thakran@gmail.com>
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

Hi Jonathan, Andy,

A gentle reminder about this patch, whenever you find the time to
review it. I'm happy to send a v2 if anything needs to change.

Thanks,
Vineet
