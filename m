Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=UhtuXYdXDHCtwI/iMoeoEKv0RLYn88jcrGnoi4Ha+MaH9qk1BPs0M4k5AJcePHhWHNe3
	 NfMSVW84zbHqDn9yKeDCAmgocnL/8h+Ap2VXB9DUtB7tPMP8+1eookvpXmqg1GshoEj//
	 7M7ZVt9ZTMH7qCWgJMDnY4wTmA/qGbumbLwk6vkUjHiNq0hr+K6vvm49dmt048gFEUd0q
	 NxLALTj9hLd8mAFZ2kTPG29SoMEE5xCQgedgiFEQfRA0SOp6jtWF0rSYn7bHUus39mxPo
	 H/jxdXofoC5fVqpYxLtHTvZpJXoVMAqbH2tPhdIX9BYmIQ+qnk40i/amE1pMieWJr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=J3JOXczMz4c9a8ZwpvvhhqsstAEWJNtbS3sM8TLG220jQBG/djJwlo/PoNuB0bMKsG8J
	 x4XnIaczC0mTZvIatIxCwBmfXiZXozBiymdoh0ZxFaYv/ysEAZunHOjvIki+rw/6h6Oml
	 VFoL36UcOgEEEwit5803YkaREduTxNdcjzC3JiWvrFBd7QFL1dr2PKg2zT0Qv7Ej5ISIQ
	 DwMxhVpLCmpj77+2g/vAynsiCAPEw83whcBeji3TdK+APeY858b6QQjD7yFr9maXUpEky
	 RogUWiQOQ7xgLAIFi48ruy38URi0ayG4zz7SxIFKQVpaK1zqD5nq+wBlJ+B2HDRK58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104B2606A334
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083110f8f.2
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=N1JNc/sPA5xQZoE3UnJVn8fCR+2Ssv5iR8jODaF8X3XjGQS3eKRwEJy/NHfb+sIBFg
         K2RczT4Vnag5GUfJmll91xMluivIGtn429E9i7F8TlQ5F+t61PdnSEUjEyB7vLHXN2Hq
         wsXYDHbqeu/g0D3maDgmf5MaOoebHU1CyTqRj8Kz5C8q6ATJZFoTnSM0wUB5ficKDYYN
         VbiLbmXsGlL+pRWJrGxEONkITeb+OFMXY/YQwQT1qnOSaj7sy76mUrWAAOPUBntN5CFy
         ayRJakunZi4bpWK/xnd2a6ea2J1QKnRxqo0WwgYG2tIuPFSUS7GLxCvtPyJvmrDXPXDh
         lNQg==
X-Forwarded-Encrypted: i=1; AL+hErHThG5nLa1P5ZwUS2tzu5vwKxa7c3Bjttakya858dckXQhU33JlJHPl1T64esQmkLAkBCnN/7GWQt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5PBPGUj+RDEQnNwgCK9oynQzvv1+lO4gX37F/XGzP7aBhR2NY
	X6AMxlxQAXtb4TqbAp8VIchEGTDuPdXnL+EfB3kbsTwbxH6y5RptSNSpr+HaAs4ElkI=
X-Gm-Gg: AZFdTZclWaE/FEv4xLTVCaCdLIFVBdCv9MDAKgqBvb9WbJikiQ856pmA5r3R/GP+nzf
	U1/lMHzuqB10iVtKihzq8P1FdGCJrkyYj9r4ZImRaHxUvJo9FihvdrDa2c0Vfj9xsVoHZ3I2c+P
	Oc+jEO9hRdoF1iTvJg26nvgEfkMjFEA5YXEggAqh3L14XdQYooeThOIQyxH1Wyt53BOOiououth
	Da8npijVejd+oemTojF0JwetjsjSQlgnCUGl+mrA+HAPSWR57xDRNgYD/da8eUphBJGHMaS0dsw
	X62HP1CuzYD70i//QanxQCfdB6bzF8J0vR95YaSp2ra+Gje5cc3o4xn2sHYnWfOezDt1PUZxelU
	ZbS/muJeFjjd3CY5o9H9QSdSJmFyZdb49NMXEF3C1O3+0TIJQcEYrJc9mxGPG6NLyK8FeIOXP0R
	4+SSxUE2XTC/hVscDAhXj0P2rsk1HiVUpoNa0VDkneOEqlH5QChCDAn5de9BbR+LhRHnzMqeo7O
	k8+foCpk2JlhKSXp6BJ28iSckmKfHJhRshUyjUDnR599na+jDQO2U2xIoyQx8Y3FWNq/hX9OwSZ
	KNfVVrDEtKb/+alpmUEUE6A/D51uxZWzQKrk+2WHah+1REHLwdE/arV+xG6C4w==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
