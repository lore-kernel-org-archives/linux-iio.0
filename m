Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632275;
	b=xdDWeYScm9Wt5948quDt0g/g7c1mI5tXqiVy+StFtqWhFvm9tRdwmBT6SLCxnx+DJnTC
	 oUWOqqFwNPjiUowmD9HguGaK0PcXu1bE5xoXi4yC8IiR0Vc2QpqVPGIZiE1xHp43ymeph
	 ZUAiO0tpoYrzrsb/G6t3m6noAy0hXKKRDr4a6jhRM0CvLVv9pz17HDQ20wcR6f8WekyVb
	 d/UMdrCtoJdcvX6G0thk+m6W9FNIG13AZuhR64akN8W7UnklhXKkuU0IFtAHpZKYs1TSr
	 ion8R8Sfji7Tyl2tJmmdAJftg+yFvyYgLgv3dawM4qzkkGcZU3BlJsR4HQW7bQ9rBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
	b=bR5os7JX45N6e5I7EhWPhxCo0hjt+fp/Z48lEcbqHd4emsgppCHlml4OZwjfh0xDW6xN
	 9VdPbs/XxtGK5siq3eb/KUdCiYs3gx6KwCTMfFAQjO1Pw6RPfe/P8HUniakurYLX//sAT
	 1Bxm0tFRkOh7GHDQRFJDRqy3U2JLy4UmJpBQt1xhj0FCJfcB+PsNeeMY7LBs+qPd/Tb+8
	 gX0Z4xDQYOkPTRCZS0ylhTgQoCvd891bFVdE5rWDyIrEVQZ4KPBYppZDlH42NGzvmE2+w
	 Y9yphA3qB0736Hg6ndVlhZrSv2fSKicjmiqI7kX6Zns2IduG4hdhzLdO5oA4WfSnIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67EF606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 08:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1262134f8f.2
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 00:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796632273; x=1797237073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=ja7kc3HCIuqf5yrB4zKHkdfpRMG/1OP/A0m56ENDpGZ9GJSQa1TdmByKx2SgwvrOwM
         L+rZJD0Vs9ms5OpcuqWvzg/PLAG5IIkhvErI8v/zE38BCrBjtEX6KO+TO6iNUMiyqXS7
         /36Ehzx82tJ0c7Zp+5wfO/5KhgaQfzCOjU1DuGZbNSSYCUN0alcq/v+YpJFIHIQ0PlsN
         HwTxx2F92BsgzQjphSscWJDWbCEcYfzrFYaFFC2LIA0TPwbqzVX9tK/Eqcm23rST3Usv
         NEjSGjZhHYAJg3+oKOYEKUyTq4RUjnCxosHhNAqWztU8aOxMsPrFKR9Oa+vhz0jFzsq3
         We3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632273; x=1797237073;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=oAItnml4AkgOUT38x5Er2QEF1d49S8vT/oiHjdL/468U4opTwVGwPLKg3wwHOyPtYE
         MLcZQmmeBVWwwOIIBAyhNk2e4LKbP7sSJadT1KujZV0SPnw3HbFKlKUuTBOLoxNTulA7
         MidnYOO/M1gmK6IsagZIrOVh3Hmdd7VHKRFB98iBuvVzyHQpwd0IObh9ucwEpbMC4dJi
         Yiz8ZKa7cDjdsi7MoJstHz4G+Z+iSXk9OGhDOMlAJ44NbavlEumgf6vNDEFDGz4F0ey0
         u5Vp3R+8GmJEN84trnU1H4gs78cohIx/cycOZLQ/yJXGbNKAKVJm8ay4/9pzAQY3Lh7Y
         bYEw==
X-Forwarded-Encrypted: i=1; AL+hErGFKoz7Sl8inzzahKUYklz2Tuz/8K5rSTp0xXCwY6wiotT6H0hiR5L7Cb4VZRErDPa7PoIqKh1BhbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC/IADr6zphY7RIGy+vx+1ZCMhsLBFGDmKYU6qd2yJBmKdvbGy
	WAD8YZpn6clN22m4wH4XMuKQqFpSsMw4x59a/kBmdarkC8bjWO/kp1qu78eUEK2ZQZo=
X-Gm-Gg: AZFdTZeYcc54fbTn1kjAbyGlVZMvPOrbVT/tVs1aju0gVLzM9dI+U/S3j3XwonNlBHg
	46wO1vqJdnxCBRH6dQfSoT5tBYtfxmx6zGFeEDBZ0PTCEkmM1z3d2esZXbX7s6kady7tWtykZvX
	CzFkT4oFHgb1dOEs9nJjms5V03O8PB9NuJfJP8xofndFGn89JaXlC3CY31kEZs9DpeakZkpvzJl
	kXYHbETvjIR5hXDqVDyLduD0l18yBHzpGWd9Q2mt9j0Pl5/z6mCw1RchYlQZ3R5js5kClTqTuwX
	xeaIHtKGvWzMKttLpVLtSTdQCXMXs4kzb7WeH/ylWfW915TPh3+cT6Wduzw9klTysce+L7+akFb
	HhstQmP+lLHQ6KMXc1hFDmnlytZ2w7atENoLMu8TrMLnIMlcgyv+Smm8bY1mPuM86D1IRBKxJsL
	VjjfH3bjYc1DvCzzAblLseKr81jRQjhy2D42e8yxYbH1vfJyd5oqqpNziFMUhAZCX2JhNd+j5jc
	X1R2wo1BTE9UnQ02nZvu1r3HBu5FwtaqAb+kqrxZfPHzTpANxwPF5qynUYU53hRhiGuOa1QL3Em
	DAMAliKphR3kCPqeT91c5EERNNRVz8IG1mGQMoS2NpfCaCPE8fH7YJpi4u1AtT9gi2pi6CF3IOa
	ImqqedR54w4nlMS2frviFf9nBHh0=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr19982448f8f.33.1796632272987;
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm23406623f8f.36.2026.12.07.00.31.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <64514cc4-5f34-4cb5-b7ed-fcedad0bbff7@linaro.org>
Date: Mon, 7 Dec 2026 09:31:11 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v8 0/5] iio: adc: add support for the MAX34417
 Four-Channel High Dynamic Range Power Accumulator
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com,
 linux-doc@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Marius Cristea <marius.cristea@microchip.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
 <20261205224220.26f7fed2@jic23-hlaptop>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261205224220.26f7fed2@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 23:42, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:30:34 +0100
> Neil Armstrong <neil.armstrong@linaro.org> wrote:
> 
>> The MAX34417 is a specialized current and voltage monitor used to
>> determine power consumption of portable systems. The driver supports
>> getting the channels voltage, average power and accumulated average
>> power and energy over an I2C/SMBUS serial interface.
>>
>> The MAX34417 datasheet only specified on how to calculate the
>> accumulated average power, but with the Sample Per Second rate
>> we can easily get accumulated Energy in Joules.
>>
>> By default the IIO driver only supports single-shot Voltage
>> and Power sensing, but the accumulation can be enabled by
>> enabling the Energy IIO channel which then enables the
>> Continuous Accumulation Mode.
>>
>> The counter is common to all channels, so when reading a single
>> channel we will copy all accumulators to registers, so in order
>> to permit reading individual channels we must accumulate the
>> other channels in the driver when Continuous Accumulation Mode
>> is enabled.
>>
>> The get_unaligned_be56() helper is added since we effectly
>> get an unaligned 56bit value from the HW.
>>
>> While Analog Devices originally provided an HWMON driver for this
>> IC, using IIO makes much more sense because it provides
>> much more flexibility to support getting the power values
>> and will make it easier to support trigger to dump all
>> channels in a single shot and then support the Bulk Update
>> feature to update all MAX34417 on the same bus via the
>> trigger mechanism.
>>
>> The v3 implementation has been completely revised since
>> v1/v2 to better match the capabilities of the MAX34417.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Applied to the testing branch of iio.git, so lined up for next merge
> window.  Make sure to check out the minor things Sashiko called out
> and send patches on top if they makes sense,

Ack, thanks.

Neil

> 
> Thanks,
> 
> Jonathan

