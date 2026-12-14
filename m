Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252337;
	b=vTQtMcZ73amAPOQvapr/FrCpOm4qMNzvOg4HEv5X+xHQdAeiTxTyvSwjkR4933wfP97u
	 UapoMRC+hR4WvimleE6T9cGFFfEn/UQp9EToen1TdaZHKdQmDsgwa5QbhEVAjg2eKAklF
	 gLr5Tt/IsxVr0DkItJKpIhqkghVvpIFFxMNVIqPIX1LOay7PVoi47fGJtXNkh+DIuwkDB
	 /VWuVtLpNTjQ+KiZafIrVl8bG4GoyVmz+vPNAf72Uzg1zrq3G7kQ4xdVnft2TAIQfziss
	 xGg8fqlXl4WNOeHX2iZaw4GIpun+1YVCdFwlfsHItVLL8KLM9JChS/As1ZYp+18LmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
	b=0EyYLHWSqbTQDxSoJMTNmEXscylGrx6EtZb4jz6peaJ5DuSgIEgQolWf+cYbR9ko81J4
	 SXQdQA1YhSPtjLC2+6Ulcf+bkK7WVapRvRSkTwlylvgIYiGB2I254RVIORLJZITac+KNK
	 yhxI5W5/YzZPoEDlGGiPr/z8ybtI7hHS48Ug/7FaTVrj57bzeY4FLpE/bZO7dskBekJJA
	 9HE7XyfXdl7ONahmXavBjFCC/uJf/fbQgsNdpI6X9CSSEK+Fl/1LmMMOHbJUemg3G2uQS
	 xOH/TFdUERD8kn2Vm7c0XLYZz0WDZTc38PGR9ATc8sDYRV3s1DqOddlCKb43xs5A83g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0FpaTYY;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE58F606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE58F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0FpaTYY
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1489636a12.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 04:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252336; x=1797857136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
        b=U0FpaTYYRsLWkumVOVn/a9B5ipxQLh/Q/NTDBu5Iza/5rzWHEDhLX44uQMb0rOIv1F
         9B9wdxAxxIi5kZbV5FG+0GcjwI7ZQWnxq8vTPVP4K/TGSRITVlA11ItXeWd6afH5UBX+
         o1CED10Gk4rCG+3rAFMitNUhLuRbW5f5XuUyZHxpcch+tOmeiDIw8lIgdJHSSV5mfNF+
         BYQ4KOBqg8x9RmBAec57CUHTr9ofLnukGGbW7KXaiBtIo3IsN2Ziqdc4dS7W4DsUzvUh
         Y0UincSFqnq/ZvB5AZZcvxIAsOD2NBMUyExgP8/gtmJH9GZlmG+GjYsVGfQ6lPa1TjsR
         hnMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252336; x=1797857136;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
        b=A6OJp8kB9k/bmqgXeMgmkCVwsCWAswdest20SqJOKHELmDAAx7tnG/bSk/qGqAz7KR
         ZxMnFRrbbDCBILlMIV4FVFRMiok21ORtWjhTecbFciHupvdilkJWdDejVN7o+Xn809BF
         5SI7zA2qOdUnSSl1P4pyX06iYIMZUq4icTbExGp+i6ySWWONQGuhAe8ev+P+tVMzAxVB
         T0i3HG4qUddQ4nvuaW24O3kTHqJ9wrXMGcLQqlYSIbGZKlh0T0cbxIfxbsZFzo2fydvc
         mAtCpqcRaFhEDQgEbQp2fN/ib4NZTum++iKWtz1DGNgNSkHWvkeEzH2k4AJlpSB4Nogg
         n9Kw==
X-Gm-Message-State: APuU4Z+gnGWS8sxmhpW562MSLSf/5uLJGlyfItB1g1yM31c8ic20lV27
	zr+hpySXDTIoENBzXPI/vr65Q6/7RIxUfOsBFPeu+Km/5ZaGVO21Iz0=
X-Gm-Gg: AZFdTZdf86fu4+uJRi7GR03G15PUSSg1qOMI/3PYBd+kLEGSbzYRFTKf/4mjegwb1Cq
	T3tQIQlh3qxnmDB3lQnvFolWrYvNVE1pQMSQufR6Tx16fsVJaZ5wbWaDNwLsXqAhdNjFoiwmTIc
	xZirjuP2tQyDg0gBlsA0+qGY6ETcHW8fQqiaed/p7kJClqCeVaqqjJ3o0OvPZJWfPD5T66G40eu
	elS+1wPb/t2ADMcSYUg++0GSEDYqhnPG+JOXomf7k4MfF5LNN7zaERsZWMI3lYzSA/hV5nViLCN
	utFYfS1ASdMHNJTiiaZPvMcQbYDm1+3QPF013AoELEZOaL6dz0u5RjQNC/pKElRkVdvxlwwZnhX
	HH1xtw3D31Tn4C5nCiAzO4YiAPsknBXzGHrrc/srCwiWcUNJxXueu9lF6XWm06LJylvx4qCfBXp
	eDZTuQGdli39acA9bXKKcVvoDP/hDE1TfVzA2vnwfGMKPSF2DwjJs7VFjGOIJJ8Rs9JzfJ5hgQh
	ZZR1nz1+9Phw3gVIn41er9B0j0AdoI1qY6Cbh9hNhd2O35KL6qSZo6eY+hU0BF5K2nP8Zl36aZK
	NcKPL1ReEj1INchjmKzH5Xo3MJrYLWLnp9cab2ImT8xB5sXxdLG/CvMP5GcAUcEuCMszL/cfFw=
	=
X-Received: by 2002:a05:6a21:3b8b:b0:3f8:63f6:c8a0 with SMTP id adf61e73a8af0-42341c17a88mr5371622637.52.1797252335938;
        Mon, 14 Dec 2026 04:45:35 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.108])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf4c06sm3716662a12.27.2026.12.14.04.45.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:45:35 -0800 (PST)
Message-ID: <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
Date: Mon, 14 Dec 2026 18:15:31 +0530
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
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14-12-2026 05:24 pm, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:
>> Allow userspace to configure the CCS811 IAQ measurement rate through
>> the IIO sampling_frequency attribute.
>>
. . .

Hi Andy,

Thanks for the review.

> ...
>
>> -static int ccs811_setup(struct i2c_client *client)
>> +static int ccs811_setup(struct ccs811_data *data)
>>   {
>>   	int ret;
>>   
>> -	ret = ccs811_start_sensor_application(client);
>> +	ret = ccs811_start_sensor_application(data->client);
>>   	if (ret < 0)
>>   		return ret;
>>   
>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>> -					 CCS811_MODE_IAQ_1SEC);
>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>> +					CCS811_MODE_IAQ_1SEC);
>> +	if (ret < 0)
> Why ' < 0' here?

i2c_smbus_write_byte_data() returns 0 on success and a negative error 
code on failure.
Therefore, checking ret < 0 is sufficient to detect errors and follows 
the usual convention
and move forward for storing mode_idx.

>> +		return ret;
>> +
>> +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
>> +
>> +	return 0;
>>   }
> ...
>
>>   static int ccs811_get_measurement(struct ccs811_data *data)
>>   {
>> -	int ret, tries = 11;
>> +	unsigned int period_ms = ccs811_meas_period_ms[data->mode_idx];
>> +	int ret, tries = period_ms / 100 + 1;
> Instead of + 1 the correct approach is to use do {} while which will guarantee
> a cycle even on tries be 0. Also, why is 'tries' kept signed? And why on the
> same line with semantically different variable?

I will move the conversion to do-while, as suggested.
I will also update the variable declarations to use an unsigned type for 
tries and keep variables
with different purposes declared separately.

>>   	ccs811_set_wakeup(data, true);
>>   
>> -	/* Maximum waiting time: 1s, as measurements are made every second */
>> +	/* Wait for up to one measurement period of the selected drive mode */
>>   	while (tries-- > 0) {
>>   		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
>>   		if (ret < 0)
>>   	return ret;
>>   }
> I think you wanna first to convert to do {} while () in a separate patch.

I will do it in the same patch in next version.

Best regards,
Nikhil
