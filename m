Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991900;
	b=4/qptwqi+I3IbMhwdvtOtHSAAeV6WyCA19g6AReus450r9AyYrgQNaPaloNUj3rELVhU
	 sT/QgSN1dwpdChbTRQh0enK1jEta5G4Du3txZy8VWD/Ovg5pFkDpsr9P3TFszIt+LP17j
	 zvUxWTCZIe9ugTDz7BqJ6b+gnBIUaC5LodAKqJFgRVAw6zT4eUUd1dEWV4pi800LPG9et
	 sK9xDNiKuirS5f8pmLal3HMyj50NkP/DYZZsFflYSxhiQ1/o3vxVB12tLYFOCukwcjBKR
	 dqt8e9WqoZwcYn6yGju4BSRTyfyLfhWNVbWd99H/trkX/wmmVJUZN7WcXzdNVN+kE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
	b=XOqjoTBXsIfKskPFMlgvdkaD2U2Dcysdd677XGMzI6wvtoY832JNc1x3xod1YkBcd1lh
	 TVwXHgkXmWB563OiRzPL/bMx8AehuorHjeBefwkrxi0IeWaNjUhMlsj4ddjWD5KfKBZ3N
	 pNA/tcBVUhYVArMRx1NgmZA9J9GLWpDmBzevueQVhbPiwvjt78xCZj0O8p0cpZdLguxq2
	 u4RbwURTEFrw3BPF1/b0Vy5TIyEobB7SNmCIGVRKnNdN3BNrJGz8CUdIzreHSBntL1ZPd
	 /CbElrjcmX1nPH2Hs+ruCy/3vMP+jXcne6umiHy/P4YYhSS8CToYsCsV1JTdmc1I2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01779606A331
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01779606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04ad2c46dso4637735ad.2
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 04:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991899; x=1797596699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=FsHGHBI08yxwMfQVRtU0tWTPs3aukQNfRu89F+pBuiPbPRcJsixqXaBZCuvyrvmf2Q
         46uArxexjX3GO/fjQdR/HyCqBO31Mggn52P3hGkoDr4PlPoelAdZePYWDdRWMhgrWLe8
         jeW5JnfsTZ981N78tFt3V2vIdhE/x6r9uABui+TrhZKF3/brrWcA9jACmnDdXNK8c3W0
         tMsLe3FZ4iTzvMdWbNQiY2DtVvoA78pz8QKL31K5BYaPWuX5G/NEuHkEicHoEAccYhnD
         ZOsSd2VCIS6u95SfHX3STSiyxu7Udz+GGVGLMMClfEHb9QsSdaHfa1oB9w/sFQrK5yXH
         dexg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991899; x=1797596699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=uzHNCm6W/E8FCVoLNeTBaq/tIC8al+ouYsNj0rR/sh2OeKVktC1lkyF53XnyQ4OQb7
         YBCOygOy+hqHbj/cPhxbSpOWir2nzFf2KpES+YE85eP7EA8WNZ1PG+G/PcAQoeCkxBKL
         R5C6K7BwBN2aGBuxscS/xbR0k9G/HcPoO+gw/hJ4P7b3DwiwJVcSEllTUR8PLLP6e0LJ
         iOqPPyOl4odQvU7jPfRq5l2RYxovshfbZfnAdiA+WxNSZSW9299t197u1yOCsYBSMUqM
         iXJ0NoQpQtNzxw90E68vMzTKljj2/lM2d67EirGQNlLsaZ58QF3t2TgzCzNzEUZt4yck
         JaFw==
X-Forwarded-Encrypted: i=1; AL+hErG04pQ1LrPJF0tFYMH1/589BNYrUlCCrDRRKLVzPRsGxzW5iW65hxaFcZk+ql+HmVVA5WVNxJSGHAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR5IaYVws/CsJIT10sRirGNfb3LqHGVuqa/OF1Z+/wWQaF5Emp
	93hK5eK5NaLts6a9+RIkS9e3cFzVN6ml4uxrA9e3VIi2A/QqtqrJFXI=
X-Gm-Gg: AZFdTZffPMzTspDWfUWCgJX+5tOIlvBbGwnYvZG1w7JB5lEF/QpEJI52NVBW0Qa4yzf
	XSb6ZC3YLlBJY2p3ucev2IT2TyxLnw/vEd6Jnkh68FNSHzC7QbxPBl9qBnBXXKPBHnUTJeP85ig
	DFV5r2IkJCsgUhuiTl5n5FEiExScfnP5B8+kGgINMsrRzhbxN2uS72Lgi7Pqck41L1XVXdsBH1P
	zfTy0a1Sl1Ck5Blbuk52Wmk0YDyL2I+DtyVkCGPp58ScFBljScUjL1XpgoE9Lrw6Bjll9GmWX8Z
	wOiyhek61zdTdALg+Q48E3Y8nNBgwm1UXEEvOtR4UDLxyM5mlL6o3QrYnUIvPUS34hUq3MDmkWJ
	BXAmvMoZw+kJprLt7IY7wLakoN8Q0GDtCctxE2vbGbxmS6FWRkV1aGCKhkerLnMou/Rox2t+p97
	hvqm6IST/+GrGlknSsxyQB+4bWQP0ZdwG8aV99PSz6r4mOhyK0PakK3KSJevzqEw500P/bc6qxG
	F17DUy7N6r+R4M+26qRGukbc2gFMqpS7Yi+CHbMpVO8eRxA79lRUKetkjkf9FUabeBtJ2MOZAWt
	+vm+XC7RvX3zZsuPeJf72sPRQd8pjFKV2Q1uzzgyKEfq/pifhr3i1gTddz8kji2+uuAGco47Ag=
	=
X-Received: by 2002:a17:902:cf4a:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f47b59a51dmr26214375ad.8.1796991899164;
        Fri, 11 Dec 2026 04:24:59 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm16951095ad.52.2026.12.11.04.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:24:55 -0800 (PST)
Message-ID: <5ffd38f2-b249-4597-a3fa-74c3c4c33639@gmail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0530
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis
 MLX90393
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: andy@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dlechner@baylibre.com, jic23@kernel.org, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, u.kleine-koenig@baylibre.com
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
 <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09-12-2026 08:39 pm, Ashutosh Yadav wrote:
> Hi Nikhil,
>
> I am interested in working on support for the MLX90393. Could you please
> share the current status of this series? Is a newer revision planned, or
> has it already been queued for merging?

Hi Ashutosh,

Thanks for your interest in the driver.

I was away for a while, but I'm resuming work on the series now. The core
and I2C support are nearly complete. What remains is addressing the
review comments on the last revision, and I plan to post the next one
soon.

>
> If you are no longer working on it, I would be happy to continue the
> series and address the remaining review comments. After the core and I2C
> support are settled, I am also interested in adding SPI support as a
> separate follow-up series.
>
> Thanks,
> Ashutosh Yadav

SPI support is also almost done on my side, and I'll be sending those
patches soon as well, so please don't start on that.

There are other features still pending that you'd be welcome to take on
once the core driver is merged, for example:

- Buffer and trigger support
- Interrupt support
- Event support
- Power management
- Calibration support

Let me know which of these interests you, so we don't duplicate work.

Thanks again for offering to help.

Best regards,
Nikhil


