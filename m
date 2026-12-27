Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415196;
	b=LW2Wnj5UEWSchQeiy7OMPjoKIfDUjLF0225kLMSGw2vOOGCAEcsNQDu+uXf43i3UiNx8
	 mDlR/bD9wLJpo0EY/kScoNc6KWwDfS2AwGBdYnSwlBPXvecBRMSS3pZg+bqZhRgvswbhn
	 Rm7q4+TXeCjw7Pi8wwDXNn5n+XtD92H9F9KWVSnJjGX40TAL8LSEpnAlfz9lluIBOoJaB
	 NwyIdoPwKYKesxQwn/j5W7orMXa1yRduWKWex1qNB6KPBBR1QXklSl2rPp7PsgYJIX/z/
	 GeYcbznAp9JpQ5Mf3DDyJd3hxm9XGgAkLpyNDMan45XofBluQrZT+gdqKzn2nuzzgGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=qThuS8PZnN1nfOHYF8EA7cagtRPa2X3qMZN5xNF0ZZb1N5M39geFlFVNh2sGWqBDKhG+
	 C+aotQifENBa2sZRJu7wuox1zjXxHxvwWeXb02RJJ2o1nG3PTXt8PdF0I+kt33uJghhGS
	 lKmL/frpgQABvv1jbMG3y1ELm/EXQ4uQtQ+BcNllb37aef+238U+xOnnHF9xtzvAZ9qXM
	 ISBne9l/kJcdbRgkSxzAmCVjCbVXM8V8niwxzgvpW1qb+MlWz1QT/zC/OD6BNEZaYsMMo
	 AwVlEZxbGuJI8OVBGXiIVQBf0vFWGD3rVsBvnPF0bmdA/AADEgdAOdW56uT7b3P0RBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B4B606A32A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B4B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so35348935e9.0
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=Q1j9sJyzbIQjdr91L9yoe6DWNlH462E/UUnJcKKzXX/3O0CNr2H3YkAZRIJU3qo7TC
         4SbB0gYE6jxDBliBJZ3uZGxTKxI5IwIyFBzJWSotOg0gmRW2ps9+TMgUoYl5hZI5d6BG
         a3N1cUOUahZZbR3u85V+22N+ESKknAvbhryuiGxG0wrojn0lTKDmrG1v7LzfOadrL4tN
         DjxrTMtXnDhxU5XzmYSEr48AUWuMMLEtbdJNPfzpCujSTV+OoaYwAZC8D/g5RDDYhCST
         7rjb+r0BtllITOhKr99bSpevLm0iKX9/+TJgqc61ZSyD3EWe277liGhVMb8EI5YjTQUf
         0PFw==
X-Forwarded-Encrypted: i=1; AL+hErG5P8hQiLHwZuWXUtdE2+PKIMJFbTZZ2BXlrinaPhqoHZkCGtg8eZM85SLoKJWXEjeATj/uKB7NYVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlpGickc0T4C3k2p5Op0Swall3l4tWxLi8xEFeZTuElm5ruWJr
	0+qV4z/WVNwOLz8SX/gEuVxnrBBB7WnQ1iODrh56iyPth2fsqROqqJ+NsAfRP4MjUXE=
X-Gm-Gg: AZFdTZfcIr6aY6mQIUJVQ/XupywPLr8NfdGU0YnFSsV7LLizmLUkIxa+0HZyfCJhN6g
	oOMtElesuYFdJZWkGZSAAEso7e0g4YultJxIAD++r8JN+NB0WQz6wJhYJBSwkph6JpBlC+v281i
	1ybpEEJr+gAgeUvBi3r7Z7xFI5Hibcb/sTaAxGtHmKvniSJvNgxLDDNIqi/zM+t7wsWjYISaM9C
	fza+aTNhJaR46vfSjfTpczftdYlRM1SZ0Ga0ehn4kmX7EwqGTn8QPiYvBbPsUVHFjiZE+0yBsMS
	LgDtUPTpTjVhxF0cREtpa6Beb0rZqz1csFbi4JuSlzDGHgekS0xgQRIKEny0xsOuXseo4LEH39j
	yQYZJa3cVbFGRNGMNrQ/j/tDWWEVJEvPrngTAmtQxvq7ZT62ZzKnxwXxXGiOXlLXubqraFspX1A
	c49gSIhAPBmbhhLE/4x28RTnQQoUAhuw8KZQMQcAFax1z/XXcyqj4vqpkIIwyr0oj4EzvLSaCQf
	LX8+D8wddKcREphIBTkwwL7jrEb9+h9dInYPwcQLYIBaDTYSwTvnoSdtbn6Dlz8SopGUgF6ubPv
	DZGySbiAiB3CM4zl9luyJ3Zm52aQBFnPEe54sH18ud1xNgrd73C5wnqVKfbvWQ==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
