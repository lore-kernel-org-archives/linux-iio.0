Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272642;
	b=126PrvbhP9RaSYxZHqPq3HHUcNx1JXVBHE4K1KpELnkIDMLVyAOaGlTAtCRLnAkLg0SN
	 KGzwuu0gM58WSFbPBaLda0pDc8CRk5+Xq/vxkt3CTSD7uythKEuyaRz5pf5bNE8IRqBm9
	 tuO0jC27EGHeXnCFp6PJDEZ6bl71L6LYObYYXQvBx+Gwn7T+hmAlrhzgIO3bjVKgzNW41
	 cv57SrFvYEwccQVYGDpYxCP1/7CocoKfSfg4Wkx47xjPGogGHGMte5m2x5KaeanMwU1un
	 hZGKkoRgnT6lwBKPN/ze4ySQAd+ddjgnUfm2k0JQoBP4m5OLyNgRqw3eaDQRJ9GRoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fhRtdiDOYxgZb2gx/pOBVQqnqwZPd/zU3DEbe3n1Nek=;
	b=HE4S3UmXVSmE8gz5i2wox5lCUyvV+0MAAOOBwiZrmYUYaoI1RqXBl2l2sE66gdTU4Mqd
	 sCfYl0olF3HdxoCRkPP39sFDcoW5Tqdm/6Fy/jq00Sd6qUedApHM6WnMAx1uPSyFm1Ws0
	 1rv+LNNo3MNAIB2RcCOFM+CemvH4nsjRt7nKLQ9rGuoRppF1R1iFzfsIRPaMIoP1ufuZx
	 FBMwZqUyH6rURWS3G/Bz2S1jSG3xEDR1WJ6/pgokm7PzmOb6uTlkEg0N170XG353mUTCL
	 UCJYxHIVyq808u1e/XQuF6JEjUrPy2b0GyEQ5TgQYmnOLJVztqo8oSouO752QW7JXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MFSxtG+M;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891E3606A321
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 18:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891E3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MFSxtG+M
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862aca1ed4dso1417214a34.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 10:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797272640; x=1797877440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhRtdiDOYxgZb2gx/pOBVQqnqwZPd/zU3DEbe3n1Nek=;
        b=MFSxtG+MmfCmz0MqsKXgZCbPbEaNy5cYg59Uu7wDir6uZn9LJ65o0EI5JLbOZk5Bqn
         24Insx8ioGWAZrvPpIp9ERiJ0ii/o5Ohjb+1XrGaGndd86d6u3Ujz0J611W+Jr4NDm+k
         +pxIQ3JZ66BLMF+IYTZyMRJvk/yEWuZb4w7Mgu+UzQ7k56cedyiIEh45h9UbBnHL+24n
         TBNnUKTNZnWWE+iIa3hU+xWbH0nEG/Y5ACFue1SnN5wWoJG11PamOcREjGMLKFCQBtUJ
         JEh3zVwMnEX54gxSp3m2CsBErFdROMdB9Qgv6mWKLYqVr3Kv2DHRBBNLzNdJgtp3KcLj
         tN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272640; x=1797877440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhRtdiDOYxgZb2gx/pOBVQqnqwZPd/zU3DEbe3n1Nek=;
        b=2XOWNX9+I3OAdidfjA03VKp47nmnmAc6p0jWWWIQWeGsVNu9780qZ4Nj01KKcUAahO
         EZLH9njK4heWjgfpUBqfGxi/unqajjymkLiko42wSWp6zQs2HIqO92+gFl3kFWbqpKX2
         SomtpSXBsUDxz+SQaYEXMjkG8nfgNiO8ndCgT8DvygjzRS6pJ7KSrexGFu9PQxaeIEYK
         wlvCfJ3DJiFTEgG0L6rrY2KWPO8tB5yomPKx7hhl9ZNuTa0932baVVHoUu24iyWUrqFB
         yvdhbrn/Prrt+xL1KGE5PVPoEH+tST2aCKOVw1b8mpMTJnvEwknfq0jqVYbNnQs3hbr/
         3q6w==
X-Forwarded-Encrypted: i=1; AL+hErHbfZf2DDTIS4dmVhr8luERqPEM2NMD7jnYywj1KLh8676bdE2/gyUBbfdTGqhedO5+Qfb6G6uAWTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yBqeILmQKcRKWmJ2tj4T97TCPxxcidYliPSDhbLB+KMHfi1e3
	u7nNZzFw1c55ZqmBDoCGoXMGdQFt2HD1mJyZIdljAfuDdsxxdgevngHU2bYTsXl2Ylo=
X-Gm-Gg: AZFdTZclFWFbN8WaRhuJFeCSomTiBhVuh7EHC5GuJdxtJieulwg/Subg+gVep/6MNBr
	nL94SYiYuJMNPqelRtLhL+k2e/uN/bkN9x35vk+Rk5NE1/3JyatP5gDoHiakhPRFKsFCTXjrY+B
	SBh5wUmSe4I8oJKlgHtr4hcWEUpTFajKFY26cqciOv82J4Gx/azHbqgIkZGTuoDNRTb0y+BT+to
	/ozyA3zQjBDUfq8RBzw1b0lmD+fhDiYuDq6gRHSQM3jm6iQrYzqy3z6Gqvv68mxZ7sK52O6RMYY
	zNTWya0wVD000VZ8M0BhjLk2EVEfamDuJZSx17bs6g1wKXIvGb97wUfD7UKdq4hq1Z//XYBfsgz
	ftr0P0IXhTQcTardnVq+EgOjRPaH6Vz7f1u6xswBAlKehrfXzh5nXPeY58tqT48nevnQo8SB+Vr
	GZmAJ+5I1+7OMqoL8yWJAiu95Fm2IekAoaQsmRfuMXSxxvq10n2WlnlYT7GdHQLeSbYeGi0D7RT
	XCYbc6nlaLRErF2n5FRYcwPos2rY13iS9HlU1UAqLB0Am+Z3hMGYgINgxhyhMAPMSsqMNKYud4M
	3A2vn8dcqx/2z0+hVpooQqp9G9e1IFz4PVntYS2S7U6OsoU4dXmX0w7mUrqh1u2U0sez7/B511T
	CqN6YRLU7DZujnJRh12fv6dVX
X-Received: by 2002:a05:6830:7195:b0:863:acd7:a758 with SMTP id 46e09a7af769-8646f75d121mr8766839a34.18.1797272640612;
        Mon, 14 Dec 2026 10:24:00 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9? ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd3828dsm5796164a34.10.2026.12.14.10.23.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:24:00 -0800 (PST)
Message-ID: <14e1c522-5d2f-4798-a024-166fad6af652@baylibre.com>
Date: Mon, 14 Dec 2026 12:23:59 -0600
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
Subject: Re: [PATCH v2 1/2] iio: adc: ti-ads1018: add a lock for chan_data
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
 <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
 <CAHp75VfEyeWGNwKRwhF66Ni15-PsVU6uJXe4c9BfqWStbWCzDA@mail.gmail.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <CAHp75VfEyeWGNwKRwhF66Ni15-PsVU6uJXe4c9BfqWStbWCzDA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/26 11:20 AM, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:18 PM David Lechner (TI)
> <dlechner@baylibre.com> wrote:
>>
>> Add a mutex to protect chan_data instead of relying on the lock taken
>> by iio_device_claim_direct().
>>
>> This is in preparation for reading scale and sampling_frequency without
>> claiming direct mode.
> 
> Why don't you want to use scoped_guard()? I looked briefly at the code
> and found nothing big there that might uglify the code much.
> 

I don't like the hidden for loop in scoped_guard() so I just avoid it by
default. It actually would be fine everywhere in this patch. I don't see
anything here that makes one way or the other significantly better, so I
think it just comes down to personal preference in this specific case.
