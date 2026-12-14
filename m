Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262251;
	b=xPkZ6K2FfCbp0nXBoGf33lt/1X+CZL3MZY8i5/UtNXiFTK9UcQABAfeNtyzoHaYe/Y79
	 +qCbMWqPkX18liZtk01aZWxIYCE+DBHvuBKlrrd8fOsjWqjSD16BRCthBgAKoCEjbyf3/
	 WbrHRH0AvlRJD5A+YYIHCgt3EC3CkPD0byy4Ux93ekcmyJ/cvhMv+ZxrE/k3vcu1GjLxL
	 QRcd9c5gfKxaTqxW5dHTvFrV/cRCQn5UY3CQl4Ys+YWV1KkOkNy5NYavcUY9uLm0yz9A+
	 S6eyERQS9Kmw/LLZ1JbeDTs2LJbj1GDzm8w4BbRRi0rZyxZ1d4lMU7trP9kLF1slbKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
	b=hIg68mp+vCiw5PMUDiqsNHRx0H+yZYGymOz68J0yLvz05PiQHXh+Wv7lQcASJ7XDOyW/
	 6M/ABM0SLJFx1GOxnTaErUb/kweaSM/bAqN9XxFas7/ng1NkDnzRsthVbdC82XcDioQve
	 RTPt4+bYR5qtbs9ajfA632A1zo/flbjKfiRMKbtCZqizkb+mIVJCPZ0R417jc+i+r8FlZ
	 eOXzI1b1JMTgm7c1nv4IOMwk/3cqXGwgg0trkgPhhEo0XpHbPUOuejpZhXFJzjiGCDYAW
	 YSrMIAePDbmk0fckiNYwnNEXY6btHp++kuRXGXLA3o+oGY4hQK0LQd25OIiQ5OPHkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH7L53oV;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358D7606A330
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 15:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358D7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH7L53oV
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so2114933b3a.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262250; x=1797867050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
        b=wH7L53oVeVgRWEhf+nYNS+RqtPNmUKa8f+SGurrb0UmNFflNDz1SWI2wZkmYpfWDTr
         hdKa6Rg+cOWyytzz34dp2Bboy6wPQupvp9Exfa48dIBoIxZxCszf4l5Gup7QGiSYF8tx
         F6+GMBAxayXlsrKH7JVhXDVKbjG0rW4nWkjVb9OiWE75qRE9af6HRkDNIJT0M3qXwMbg
         0XZOP8vgJh2sRrAl15j/D/G4SZmz6P9EG+KTQsE8Kgh3AD95BODYD85sen0Wg+xmxc6I
         L7Yd9fJUINfJKv+z7a4amoO+3R0gQN8LazXwUvCLEiqnJe4mfYZhyrE7nGaKCDBo6lLD
         ESYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262250; x=1797867050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
        b=uDL+bvU+lkedi7GPKjh9bu6Kq5CJamVWK9zCdBOsUVrjz50K/yzlQ7omrx0pJpLp2V
         AU1lkNlumB+br3UDXrAfs7tL65IYLszSSkWXNfTXmHfLyiWyr2QCSicbY9jK9GcxKph+
         3dBmeisYFouPQM3lIsqHLUrTtv76AlVmTXMiLLZdKiDoYPUBv5jmjrD2nTUBKj9pEYTL
         XWXMCaMSoMrari+qYZ6pDsiG3s6AkoEs49G0YUrIGBG9Ca+aUN6TLV7oXThVjws5hrDS
         oSwJ8b0uJAyrSKMtdeZtF/RSyEo8eEIO3UzgqBAIqsfJ7WX2nL7UHX9sninNrimJ9Db2
         ZvEA==
X-Gm-Message-State: AB4q+uFR5fakX8umIedfsUl/eBtSty23x+1p8r6LANzvyOg7KkNpipCi
	+FXoISGXGoEk6MX1c4Govc793ktV/s9KIaZ2NuH1CUzVf3ZOMwQ4WK0=
X-Gm-Gg: AZFdTZduDOZoaMDIkF9TTb/iGGJvICwlXjcHHOg7BNp3ozDZIEb4IUiJvaq9roVWPVr
	g/jN5Uvo4WYeZyR1UuRXIXym3+1Jk2zYixhRg9NO47gAvLprb1YmsHXDZzdGSBn0KVxjQdLzXHU
	agcjiCGD0qx06HccFpBTag8CTtRqa1GagyLgTO550IDE/z0CzQOLOzopBS5gRKKsN+Sa28d2tDa
	t7p4NEaRE55MhXscMLx1438LZZe3kC2aYFUQpQcoELP0Mj85N71o5TwoNe7LJQ5JHE/KrZobCEh
	WuuqIDbkyw6HmhzsPWl9Sf4MfP44HNxn6gCwx26e/tM62+SNu+cE8T3LPtmNR0S3fDdBjxmT/6/
	o8AaJ1Ta8t4Ux8ZDfyipgQdPBfwsRVrywUoEzG15UuqDu2hQ3neDqwUGxL75dnZ6Xwvynk7DbqM
	EAYVnW904fVFDx9D9spettYB5QtiTC3R1RaLNSjFM+BRegJw2Yt3VrLkuutnYEexO9tU3e6SVu+
	nXrFkcUkApf32G9xPx/qugudXQM9TIZxs0sESiC8wrGgYGhY2HuHXDdknZY0pnjKeqNceNTECsa
	ijPWa3NG8XCi5pYfXARW2p0d8pCV0gAmKK5ymiu4SsgoyP0hbIZRrjC3HnPX4l3xGIhdt6P0Pg=
	=
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4740046a91.27.1797262250351;
        Mon, 14 Dec 2026 07:30:50 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b575bc7sm437324a91.7.2026.12.14.07.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:30:49 -0800 (PST)
Message-ID: <d689a0be-d18d-438a-b67c-c7093a25bfff@gmail.com>
Date: Mon, 14 Dec 2026 21:00:46 +0530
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
Subject: Re: [PATCH v7] iio: chemical: ccs811: Make sampling frequency
 configurable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org
References: <20261214113251.15956-1-nikhilgtr@gmail.com>
 <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
 <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
 <ayAJvfzJOfVQxvku@ashevche-desk.local>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <ayAJvfzJOfVQxvku@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14-12-2026 08:52 pm, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 06:15:31PM +0530, Nikhil Gautam wrote:
>> On 14-12-2026 05:24 pm, Andy Shevchenko wrote:
>>> On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:
> ...
>
>>>> -static int ccs811_setup(struct i2c_client *client)
>>>> +static int ccs811_setup(struct ccs811_data *data)
>>>>    {
>>>>    	int ret;
>>>> -	ret = ccs811_start_sensor_application(client);
>>>> +	ret = ccs811_start_sensor_application(data->client);
>>>>    	if (ret < 0)
>>>>    		return ret;
>>>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>>>> -					 CCS811_MODE_IAQ_1SEC);
>>>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>>>> +					CCS811_MODE_IAQ_1SEC);
>>>> +	if (ret < 0)
>>> Why ' < 0' here?
>> i2c_smbus_write_byte_data() returns 0 on success and a negative error code
>> on failure.
>> Therefore, checking ret < 0 is sufficient to detect errors and follows the
>> usual convention
>> and move forward for storing mode_idx.
> So, but why do you need to process with positive returns?
> Are they even possible? Note, when you put something into the code it makes
> reader to think about it, and here it's exactly the Q reader will ask and (most
> likely) waste their time.

You're right. Positive return values are not expected from 
i2c_smbus_write_byte_data().
I will simplify the check to if (ret) to handle the error case and avoid 
unnecessary checks.

Please let me know if you want anything else to follow

>
>>>> +		return ret;
>>>> +
>>>> +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
>>>> +
>>>> +	return 0;
>>>>    }

Regards,
Nikhil
