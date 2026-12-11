Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991119;
	b=ibEHFLKKuNBUsamfNIXWSvdm9hXkZt8bbXaGuhdaexv6y/Z4GcptZ9lkzMhgkoTDg+Wt
	 VJPSOp5OSiH5Adw+6MaXWrq+6X3sRNjryiwHIlOWGy/JT2+AzHMD+RPL3c+0XZrA0+Mn1
	 oWt27FfPCMWlV3xjl8641djdJgFimZwQV43HpU+vHnwQmgNaIvPLfkwcIk2x2yndt1KU8
	 BAf+EckbTJ6OqBz2twJMBYa+edf8ujYJaYjWsF85Qzx20UMfEwBJSZ/20jrByM6xmjDGs
	 riueyvaS4vjortM5ue0uieoG1cGLo3JkVSC9PS/YjSv+DsE8pseCr9iQAvCb2Ob384w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
	b=lB5EBRHe9xx1JAB4WCLzXvWpPAt3sROuBciGv5jMVvPNJxCzlt0IxDHY2EPNfZxkJdpz
	 0oEi7/gy7jXhT7cOO/0wixZMWAoOYASxzIrZstxr+pkeR2XGE4iGztncRQO282mpjO53U
	 fONuxwA/+HtedtoURjxLc4LoaFrcDyfmXc8ykOPp/4rUnarsxvcovfYzmC0cNVZDN9t0l
	 2ZiCQp/I5tTJq1nEX9BuxmWkA7GiwXMDNHC2Gp+Qx5SiBBHMuWyvf0IuaFz7i2aIpDPBn
	 qjFDxEP2xNm2x2w+cj6ZmDtftUFJLxCjFZ+VxhmoeTMJyfs5ZKjxV0BeiYvhuO/+DFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhvpricP;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131A2606A335
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhvpricP
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2efe591a1f6so3188295ad.2
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 04:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991114; x=1797595914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
        b=dhvpricP4sa/2+wT3XY3xUSqE4DZLhL1Yyh5YGSeEgne/qvAtKFq7O1Z+7+WV659jS
         bZQ4L9EL0FxSQUKUOGj1rVZudtSKThTMKDl+K81uptHPjBeOufg5Bq1DbmyBt4X4jh5h
         Hfy1TmMI80a5dq/LUGbhKTU1xr5ttBu8lLbePdsOrR6hFElcVISCNZ/bDSz2PSzvQuW2
         tGuvrIuvO+Jhrbkf2mvzF5Gpf64+lt648A309vSYPaNN2+yPBFMRa57QARRHFTh9l3mH
         reQGpZg8ClUxQUYt86kyEsBTVirzjpzLTBZvYQCEriy28qQOWUvQ1CdjZ71HxXETfx9L
         Q4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991114; x=1797595914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
        b=kO1iovCpViJzGe81SnbsDVvqKeQz91dzcFqWcIoiORErTuM4PwbSaxI1iAx7c8FDlO
         +9SwPt4rC/8xYF+JIWUlJvaFgVv2NlzmgNBXRBMi1RKv3Z5BrJuKDQCCQHNb7pa6p3qy
         WubmHAtTy6s2ZMIxAK6Y3IxafWSnLyjfpHKrW6WELGvErUoNLu77BoSMScQwDhjDHv2A
         s/sFRCdRBniNLVJ/xwJHx/yT2iqLlHai0CLnJCDumiQP3eWEFqt5kqErMt+c+Odames4
         xQklc5PXc1A4RODOWF1p+LXndvV8kOX76Pa3wXqYUmyK154K+lMZAGk1r2/RXLdcbeSJ
         H9Gw==
X-Gm-Message-State: AB4q+uEu7DFdCtRXVQP4NUyf6cSjkHQjcvsbcPSn8wlv9BgyWwwYEV7q
	4dFeq1YVnHUPv7vqDqAX66sGwTub2TH9RAjg6DOv2cfgBkI3dKYZGAI=
X-Gm-Gg: AZFdTZdGuElAC+gO7DvkoKoIoPioYPUnOxRc0tvJcYq1evaa3X0kGb/WrNZQF9P94/V
	mh1969hIydxVMnsFcRpAqOIcNOPsXESz7GvAwnXTYyreRCGvp0VaylBTqnY3AVQRNTDaH/JHOJc
	gM4bcYTjz27UaeHJDgF6UpdaOVW5ve0/ZHF/20S7fCsVApzWnPceu+eAjZiGXY4efENPsJBxluW
	LndsyDSd1eUx6LNkNvth4e1mUA3i5vYLtSOgtEkQByrkvKZzjHribkeGbFKQT1rfqqiDcyDpNyt
	gHn73OVXv7Lt2i0f+vtmH9h4Yh+w/et6jUEoICCs2X3utGuXOH1/JKXU7aZ3yU/AVPUmSnL6tDD
	FJ3QaHRmPvl0lqEkHynUbvUXu32nCrcCg7oeOOCOYtDv8QMqcRjK0DYuOmqVCW88sM5avrZmE7h
	A151WBSyq4f1clNA7EJAceWhHRXuyOtXXfQLx0CpG22PQ7Ul01/VI42JDHORvU3+agenaDzyCPz
	7JOj6j6ooUN/54G0Mzw4XvkojaxpOpd7RwLZzXvQ0Y0lP1c9C5RHjkBmMqgrqAFOucOJmUOB9RL
	ERBLL1TdXQ4mHjlpOq+ZM+j/DLbW/tFs8XEswuDrpV3PZuvIPHQdkoInIPuAt+H+OaEKRkVEBv9
	gHGA5N0dArHQL449ICLzF
X-Received: by 2002:a17:902:da88:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f47ba0633cmr24069155ad.40.1796991114160;
        Fri, 11 Dec 2026 04:11:54 -0800 (PST)
Received: from [192.168.1.45] ([45.127.46.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976208sm16824385ad.25.2026.12.11.04.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:11:53 -0800 (PST)
Message-ID: <570f4660-b4c1-434f-9c1a-f6828098b531@gmail.com>
Date: Fri, 11 Dec 2026 17:41:49 +0530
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
Subject: Re: [PATCH v5] iio: chemical: ccs811: Make sampling frequency
 configurable
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org
References: <20261104151138.9968-1-nikhilgtr@gmail.com>
 <20261107210139.4290dd12@jic23-hlaptop>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261107210139.4290dd12@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 08-11-2026 02:31 am, Jonathan Cameron wrote:
> On Wed,  4 Nov 2026 20:41:38 +0530
> Nikhil Gautam <nikhilgtr@gmail.com> wrote:
>
>> Allow userspace to configure the CCS811 IAQ measurement rate through
>> the IIO sampling_frequency attribute.
>>
>> Support the three IAQ measurement modes with sampling frequencies of
>> 1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
>> measurement intervals of 1, 10, and 60 seconds.
>>
>> Preserve unrelated bits in the MEAS_MODE register when updating the
>> drive mode, and cache the selected mode after a successful register
>> write. Expose the supported frequencies through
>> sampling_frequency_available.
>>
>> Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
> A few trivial things + a note on why you are seeing those build failures.
>
> If it wasn't for that scope issue I might have applied this version
> and possibly tidied up the trivial stuff.
>
> There is also one more significant suggestion inline if you want
> to take it on.  Up to you though!
>
> Jonathan

Hi Jonathan,

Thanks for the review, and sorry for the slow response. I was away
from contributing for a while for family reasons and am picking this
back up now.

>> @@ -163,16 +185,21 @@ static int ccs811_start_sensor_application(struct i2c_client *client)
>>   	return 0;
>>   }
>>   
>> -static int ccs811_setup(struct i2c_client *client)
>> +static int ccs811_setup(struct ccs811_data *data)
>>   {
>>   	int ret;
>>   
>> -	ret = ccs811_start_sensor_application(client);
>> +	ret = ccs811_start_sensor_application(data->client);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>> +					CCS811_MODE_IAQ_1SEC);
>>   	if (ret < 0)
>>   		return ret;
>>   
>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>> -					 CCS811_MODE_IAQ_1SEC);
>> +	data->drive_mode = CCS811_MODE_IAQ_1SEC;
> Trivial but a blank line here would be a tiny readability
> improvement.  Lets the eye immediately spot the 'good' return path.

Will add in v6.

>> +
>> +static int ccs811_set_sampling_freq(struct ccs811_data *data,
>> +				    int val, int val2)
>> +{
>> +	int ret;
>> +
>> +	guard(mutex)(&data->lock);
>> +
>> +	ccs811_set_wakeup(data, true);
>> +	ret = ccs811_update_sampling_freq(data, val, val2);
>> +	ccs811_set_wakeup(data, false);
> If you are feeling adventurous and want a follow up, it might
> be worth thinking about defining a guard for ccs811_set_wakeup.
>
>  From a quick glance it looks to me like it would simplify some
> existing paths in the driver as well.  I suspect it doesn't need
> to be as tightly scoped as it is in probe() today and can wait
> for the end of that function.  To prevent races it might be necessary
> to take data->lock in probe though - I haven't walked through exactly
> what that is protecting but as wakeup isn't reference counted it
> seems likely that is part of the protected state.
>
> Anyhow, entirely optional - I just noticed it because it would have
> saved a few lines of code here.

I would like to take this on, but as a separate follow-up patch so this
one doesn't grow. What I have in mind is:

DEFINE_GUARD(ccs811_wakeup, struct ccs811_data *,
          ccs811_set_wakeup(_T, true), ccs811_set_wakeup(_T, false))

and then in ccs811_set_sampling_freq():

     guard(mutex)(&data->lock);
     guard(ccs811_wakeup)(data);

     return ccs811_update_sampling_freq(data, val, val2);

Cleanups run in reverse order, so wakeup is deasserted before the
mutex is released. I'd then convert the other wakeup users the same
way. In probe() I'd widen the wakeup scope to the end of the function
and take data->lock there too, as you suggested, after checking what
the lock actually protects.

If you would prefer a different approach, please let me know.


>> +
>> +	return ret;
>> +}
> The build warnings are because this doesn't have scope defined
> around the declaration of the variable cleanup that is
> the magic behind these.
> 	case IIO_CHAN_INFO_SAMP_FREQ: {
> 		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> 		if (IIO_DEV_ACQUIRE_FAILED(claim))
> 			return -EBUSY;
>
> 		return ccs811_set_sampling_freq(data, val, val2);
> 	}
> 	default:
>
> should fix that up.

Thanks for explaining. I'll add the braces around the
IIO_CHAN_INFO_SAMP_FREQ case in v6.

>> +
>> +static int ccs811_write_raw_get_fmt(struct iio_dev *indio_dev,
>> +				    struct iio_chan_spec const *chan,
>> +				    long mask)
>> +{
>> +	if (mask == IIO_CHAN_INFO_SAMP_FREQ)
>> +		return IIO_VAL_INT_PLUS_MICRO;
> This is the the default, so should be no need to provide get_fmt.
Agreed. I'll drop ccs811_write_raw_get_fmt() in v6.

Thank you,
Nikhil
