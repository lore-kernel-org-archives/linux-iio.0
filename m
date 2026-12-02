Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177945;
	b=dIkyC+fUsaDaS6NFOVu2kvhz+4kGNdPhAuD0lbogOKaNA/Ev9mKZ1QeA6Uybnp48q96e
	 yFZ0rtRVLpmZvqxHPsH6zdIKKISEuEDA6KAWp9WQezdsQmfVNXZ2IX/dO9XiNfqbfg350
	 IERPjU42UOIbGsecJetgYx6O8IIqJ64ClCj7wMZcZCmb2hOKT6eFJtRxiUMEWALsVOszR
	 PJnIGCRPOMU2rCJGZt5bEjlS3lS2n958viGii0iIW8dTQ8PNubLfRYHNweRCR+1LT58pi
	 8mvgv0JNXcBtUaA8ZiHRktrFecIN9gyhAMVCAc9LZpDWDCLQVSlvGcV5tcBWjPA5SsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177945;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=/hHinjHjYnV5fbrimbXKKn/RyHJFdGrFE2wunvH28XE=;
	b=k16XNPzDi3QYaG9qSeh1i4JZzSXqW3ZUAdbyBCWkJRMI6xNN4ESNSRGaWWX1wZzcfAsy
	 1/L1oCOAAtEGGn0vZeZVgsHVSAgXQq8QALcfrceWlOcuasZMboFdStwjPcEj+CwGu8+Y3
	 DusRCc+6i6pDaJNB9p94tv2WlHl9l8pvIKS9FjaNBSGcUFN1aH5r0uQ/dybSIuhGlqJKr
	 wsUnEmrJR4AO+5BOWrZh9oNH1tpeU8P5GoNPQ6mMvG7ShRGNVgUvkX7gUUN6Bk1lYFdtl
	 IwmChMEfqGp1uee/8U23qFhQTQK9uh/ttisC7JRJgZik0r48s9kf4r+0Gtvi6BlZbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91894606A31A
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 02:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91894606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
X-QQ-mid: zesmtpip2t1796177900t29091b13
X-QQ-Originating-IP: 9Pivg4PXlBrmdIytbFVmUbg37vtVEDicPghWIAbbPpE=
Received: from [IPV6:2408:8207:8430:4de1:2130: ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:18:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12313381796886366345
Message-ID: <35F56CA12BAE4882+86c13382-cd60-4140-bf10-3f27521b1b49@hexin.host>
Date: Wed, 2 Dec 2026 10:18:17 +0800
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
Subject: Re: [PATCH v2 01/18] iio: accel: stk8ba50: support mount matrix
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Puranjay Mohan <puranjay@kernel.org>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>,
 Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Ramona Gradinariu <ramona.gradinariu@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux@analog.com
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <20261130-work-v2-1-9eccecc71702@hexin.host>
 <aw6gV2xI2vXbKYcX@ashevche-desk.local>
Content-Language: en-US
From: =?UTF-8?B?5L2V6ZGr?= <hexin@hexin.host>
In-Reply-To: <aw6gV2xI2vXbKYcX@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:hexin.host:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: MaW89v4ocMisWb/Q8yLseNZO2Sb0cViuZxLVDaHTJCFKbUUobFT05CCQ
	Ywi7VSWXt0eOxhA99Aln/WfyuY8ih15leICY7SoaFOZ1tW9nMba/LBvkZ/jgFEf8Dsu11t0
	2bXbNlH+r0vqxh2xUVt4xHQg+voRvKgGxJZsOEb6GLh6SM938QTl6IPB476rpwcpvtey//k
	Pxe+S33P+0VMQ3Xj0yn0yam4DoXDamfxVryE8Uuj8GtklAPZVhYUrd2FszvN2+pE46ggjHx
	MvVlQVroLxZJRfokKgTbW0aIcx+mgzX3OtlZvvD4tKWLv2Wa0mAwJBgzNZiLuqbiH/kP0G9
	gjUMRHblUcSYGBK9xPv4dsSO7o53UiCoEXGXRUk/UCZ0bWwytzr9sWetqzaCFRRkc4Y8nVf
	UMnAzLf1xmQwDi7zzQXBZTkr/N3nq0OIIiQBn0Zdk3t0uQKr5oMWNdEneo43S8wOR0Hzp+m
	MR/nasZYql3nvOzFz15KvQUCoa6WMacCycFkTwS9K/LIezya5/UC2VSjrK1q7AYetIMK15r
	Ff+trleRek1KRy6HqLQrREGYBQUyb5h1i6qP6PAlDuuLlVitk+hCW81HpWY23YCpmBMQ+aC
	WcFN+tc4f3mtNDQ6eNvCWBArd2uQtZiTFg6tF3KMPJvFj2W9bJw9PoysJ8b36OyqMom2YSk
	HvxL3lLDvZ5SC7aHFkJJVf6Q/kj/rZgiYvKchLM0QkmgCgB9AKOXkdlapHT13tayx6PTEm8
	bL6FErHaoL8TAn0V3bFo5jSuSiF+KL9HRml6laxy7pKUVfeoLC5zFUY+ufU6ztMF1yIywjM
	pnfMdL7O8ofSoE0lyg5Ow8NxrUA8gCC9f4VG2ExZtYWo9XW/QT1Q6AC/7tSFhAyxT8PbhJI
	zTTw4L/7qDk94ohyCHqo2dD4mkaW+UMhE0PPQ/F4uts+WUx/MYLWSOtLTyFk4H+KR3SfSra
	ycW8=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

 > Why is this used on ACPI platform to begin with?!
 > ACPI has its own established method(s) (okay, de facto), which we use 
across
 > the drivers. It's called ROTM IIRC.

You are right, and the next revision reads it.  The probe becomes

     if (!iio_read_acpi_mount_matrix(dev, &priv->orientation, "ROTM")) {
         ret = iio_read_mount_matrix(dev, &priv->orientation);
         if (ret)
             return ret;
     }

which is the same shape as kxcjk-1013, bmc150-accel, mxc4005, bmi323 and
st_lsm6dsx.

The property fallback stays because the firmware on the board this was 
tested
on describes the orientation in _DSD "mount-matrix" rather than 
implementing a
ROTM method, and the ACPI tables there are part of the board firmware, not a
locally applied SSDT.  Once that firmware gains a ROTM method the 
drivers pick
it up without another change, and a board that provides neither still 
gets the
identity matrix.

Thanks,
He Xin

