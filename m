Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051074;
	b=E31v+xj2uEz05UYA0PoXt7xxXyeDKnDapuGEYfor4NsEw4IGbtSkQKY9zna9dGJNW2CQ
	 MNOmmWKnCCMZV8gs0aDSQcw2v4QDiX2hF6FM0p4QbvVyMHgecr4NwZSJswq++FRoiTPPn
	 hnwJZZ6vjgBImBf+P45Yzuc6ehOxkRwB8Xe7BsxcLSSLp+r3YVMxi13hQk7t2o5f73m0h
	 xOOKhq0lZ4kjbYxpLhxGWjVhE5cx8WpcvHmMF6bAjPfgToWzuxBWcnTIqY6XhjzlFj0RV
	 jFYFaeHyBFJQ9FOYTRSCaPmAhajHKigYl0q+//LUP4HQqwIqI3e8iIK/6orTOvjKtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
	b=MjRtvkmwdV2xTeRGz3IzTSSVnKxOei0ZispEI2t/xAW26R8tBzn6vcyH55KEjsBHbekN
	 znzYQ6zyeCbv7vEhZOkfd8fnHNgEQ5ac8uUdjQFcNTsrIUPVs+Au2aLLN6Nee2CTD8iXn
	 FN06iUZqeoybOEF/LwWpSXeiUp71hWDt7SAqd6FIaQi8S+KTkaj70layk0E0zkBKe/Ldf
	 98Z0wz9ODdQVCQjF5eS+CKkzc2Nuw8xXvxYSwUDJAJrlUBnZuvv3yemf5Cd67bJzZhEXu
	 ncL3XYkIbKHNF3OG3U5Vgvc9xhf85EDLqWUNR2MxofPEWAElpEYUw+6WN/EJ6ry/Izg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnUz0yG;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B7B606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 15:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B7B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnUz0yG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so108875145e9.3
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 07:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796051071; x=1796655871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
        b=awnUz0yGCvTkp9Zf45EIn11XE5W5BIAqeC0H+hF56eeemzjuANpR5jUo19/Y5XXZ1X
         lfiRRu3KXE3rL+Cd4X2MErjSh9JkY/YFMkdXNSLjD6SP1yIROwEGqUcRkKrOtvZS9JZ+
         tag4JUwL0A6IHZgrAkGNyosqnkzkzo+vFOJuo+6uJG8UWMMNs05Vw9xLI9YhfqnOoXje
         YshA16O/ve/Whd9pMmFzs9s/MBZ07dTCDw+Kwk3e9Qa53zqk/gmGnZnkPQQOpXWa26ie
         GRfpSd0sF3epYBbq1k10B5xjioAfIBoRAyydxIoLx9I/nZbAvXRuVkicLoruWhvHFVGH
         zjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051071; x=1796655871;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
        b=wrAClKhtYbew+BeL/LdkFDYRkXKUwTOHY7jH2DBtmMo3LvYnAi2J02LWGEPgQqyngQ
         W2regXUn1PnU7UbCgS0qr6bLhcmpk7PYQN3KzEQIm4I1dMZJaVs+fEnf09kow0D4zkyR
         J5xdjIvrKXNOIp8gzmTIk5JYSWccGYyRj19cxZTK+w0M6T3vjcU8zQrIsEj1Ea0pa6I/
         AG674KPYtJ2vl6Imar2peAm3t8rENrrU7n/UIni4zg8bnOHD/LSAsYt5KX4GHRqhhcto
         5apwuJsIG7KU90L1w7ByOI1qyjSEJMtH1zbKrjGZTqaeozNLhdpqaONT8Dgw3c7H8ueG
         GgOg==
X-Forwarded-Encrypted: i=1; AL+hErHkEnn0rdTcVyp7oUrg+DAguM585IFgUNz+IEhl66x1BaD64ZzviDzR4MRkjm10VP/+aaQugU93eqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kKRQIBdN1LwCpI1TrjfeDPhLdejiiCOPbWRD5DEzqxkSW1Etz
	RFsP55pUGT5Jrra1oUt9GRgkUyxT9RqJggED3Cr4VLl8yMMWMAfYY5Ng0xWaesghFgo=
X-Gm-Gg: AZFdTZfn/5CCggkteWFdJ84KK8qwUpzp9hlKA/AeeAAsih2gJkkaFO33mSODw0VpX6o
	MJk0NjG2um9M4J9OQH144zdeXgFPn00lSoqC2bDEneSwK0oAyaB36XPyFSdRe8h5YjBD3HMjB0l
	JGf7HyARa1QVA9SCG+hmRNa/E5g8tVKV/KLCAubg7rkX3nMD62MwdafJ6BFE/18NWrN5TwGFceD
	yp5YADIa4wZiaRzr5PzNTJjvKr4HIuwe6V0ZmSw5cBYLHapXm6jUWLnVuZMbElAAvSoUlGYZWLl
	VOwqae62kJigURPpomw4Fl6viN9YJjJfEl/2E4kAHfvShDvq8kuiN2+UAd81qFTmWRKuzztL5tM
	4rBXQjGTyBsJyEGFus0r5bB+GjoHuu/VjOw3Ii7K6AJosNqFH6jrdHlKrEJilfNbROys1RUCFVB
	s3ty7czrgDgCPbvbYd8Ro1C500KdUKfbpm8xyh1SWyK7x9TlJZwjQmcuHnzWYXtdIIidofz7XpG
	N9xW+WqF6UKtOWhBabIbvflQgoCHkbJjRpuMuoX+oMbXO73DDRaGpsi9aVoDx5+9x/sat7hAlD7
	8J9nmZm9jOM7OXuvu47qcbHA/FpLQ64s2HmxwTzP9R9bBj//sfym+EmtGoc3M6M2nDX1+LWt4Q/
	FyACJTBKh9Vdf6a1P1FnepAG1ZRs=
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr65116247f8f.4.1796051070807;
        Mon, 30 Nov 2026 07:04:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d? ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm64501194f8f.4.2026.11.30.07.04.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:04:30 -0800 (PST)
Message-ID: <0324d038-c9f0-40f5-9b27-4dbb25c2beb1@linaro.org>
Date: Mon, 30 Nov 2026 16:04:28 +0100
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
Subject: Re: [PATCH v7 3/3] iio: adc: add driver for the MAX34417 Four-Channel
 High Dynamic Range Power Accumulator
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux@analog.com
References: <20261123-topic-sm8x50-iio-max34417-adc-v7-0-d8f87edc5086@linaro.org>
 <20261123-topic-sm8x50-iio-max34417-adc-v7-3-d8f87edc5086@linaro.org>
 <20261128203811.3f4a626f@jic23-hlaptop>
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
In-Reply-To: <20261128203811.3f4a626f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 21:38, Jonathan Cameron wrote:
> On Mon, 23 Nov 2026 18:47:46 +0100
> Neil Armstrong <neil.armstrong@linaro.org> wrote:
> 
>> The MAX34417 is a specialized current and voltage monitor used to
>> determine power consumption of portable systems. The driver support
>> getting the channels voltage, average power, accumulated average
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
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Hi Neil,
> 
> A few things from sashiko.  They seem on the subtle side so I didn't
> spend the time to figure out if they are right or not. Please take
> a look and if false positives just reply to say so:
> https://sashiko.dev/#/patchset/20261123-topic-sm8x50-iio-max34417-adc-v7-0-d8f87edc5086%40linaro.org

Yeah they are right and I addresses them already, including Andy's comments.

> 
> This is a rare case where I think the ABI is complex enough I'd
> like to see some documentation. Add a driver specific file in
> Documentation/iio/
> 
> Talk in particular about which interfaces work only in cam mode
> and which work only when not in cam mode.  Ideally keep it fairly
> short though so not too much to review!

Ok I'll add it for v8!

Thanks
Neil

> 
> Otherwise no additional comments from me. This is looking nice.
> 
> Thanks,
> 
> Jonathan

