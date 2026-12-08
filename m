Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725428;
	b=S/CeNtbRhxu1jth6oxISoPCd7fBrj/NHTi6LKjWvWVRiGZOy4+NPFRdVHhrSRJ1eK6OQ
	 ZiY6AnTn3ea5XKZz27Rx7Q4l08mIKtJMVAI/fi5IVwaTDgZKaSBYdyP4wgq75tk38ddA3
	 eW39r58M/6Bp4GgrrshbrXi8jsIEN4EBdw2ElJ5+BTRKJe7yW4vLaheTcisvYmbfV9jjg
	 wX8s0IBR7Rd6eTvA0oFJ+yBttoZt/GaGPuvWa2EqIm+MNkzTZS3T/yOeGJhd0c0e8fQnK
	 zoDD78DGusEODThyWatjd70UaO3ZdqGFL8VWVtgC4LgEheLf+DLoN9xqW/GUKFu0whQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725428;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=BVFAwZ3A4+jz+ex0wm30/7ts+4ScWOd+hxRLB8cDj7Q=;
	b=WigHt//zW+McnrramzkvBVtBeu7SRFW9/JJMDhTKETSpZ9jL7SBTCQYIC3Q/+eVyaNZI
	 8ADiZD5n02WuFAY4lDYiqZCHKFC8S/CE52h4kl37zTo6xsIvXim4I40+NxYVgiB5aQS/o
	 pQ4ggKZ9RmFEZM79K0F5f1B6UibsPjfJMFJ36oumLEMSUUPvq9+IAAl06ZYwmpVfHuCyI
	 x9SK18G0SZ8vTsiiN/eC8joIrP0ZN9O7dMsm9Kve4G7unWpzz029mkpj7TW8GijxCOhj6
	 0yCP63JUbknQQW6g+aa/X+1wL9wNEYUAcaP+ohoY8AH7vWSE9SBR0qxZ3ZaDUNRqPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3006D606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 10:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3006D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
X-QQ-mid: zesmtpip3t1796725379t5d9673d0
X-QQ-Originating-IP: 4ZcVvMZlKBRNnMJWAo1lRUV2DY8CVPh1N2T8oSZJcdE=
Received: from [IPV6:2408:8207:8434:2f71:6ecd: ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 08 Dec 2026 18:22:57 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1691428439094628136
Message-ID: <73A15351245A6DD8+281f9ae5-d2bd-4b64-a237-8f54cdfe4edd@hexin.host>
Date: Tue, 8 Dec 2026 18:22:57 +0800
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
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
 <axfCttxe1PJyTLWr@ashevche-desk.local>
Content-Language: en-US
From: He Xin <hexin@hexin.host>
In-Reply-To: <axfCttxe1PJyTLWr@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:hexin.host:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: MW//binZVb2s5onWqKxxsOqU8Wdb/wUxigJQZOfvF2GbkR4B688EVh0k
	H1VaJbSxLT4nMrb8B+Rrs+IQUMo5FmMI44Mvze06oK/LKYOwkuunSjkaHxQVXMslt3ia0hc
	DVd7nPATPTDNfK3tVdrEKmFrZrk4bUz5E9mgkesiGenF6kLF23VLrXt31GUYfpsi8YeMYNH
	e8i4SpytKzIRnXXSxRK+QEwWIy88xdoIH0C8YUcgdSc5Ka/C9B+4+dNGIx44jvWSzk+Bo1c
	w5UcqSXppo+mKzUn+1433q00XC8qsCWCh0Bx0XCkUh7tCjbvoamBkNExNuQjPQHCPjhYwDe
	y1nHicArKCCzgHEd3/mi0ed+duB0FMJtSycIK5GjCoRUWp1rBLml6FqOB22QItEfmTkRDH5
	7scSeJW7fS58KuXoIUPIuaQxt997iHkvrHJID2eMhEeGKP6dixy5YGbdOGsKQiGgSdKzaLU
	7gzW49KncNk8/7Uy2YFCzVAjW9T7D1cIeL3bVDCY4uYy3BCgDI84+x9Ysb6jYArW9Spr0Tw
	od/uj/WJFx3A1HGIGpyADrdF5UcvQzVeLufELW7Sm2QSIQA5X/ZgdtZIfpI836QSHE6Jhxv
	NeAI8qauxp+0LXZih7b7q5xEmf3VopQoNOAj/Djn6l6TKEbngpDndRVZYq8DaOutr1g/T1B
	Ph9/oBXs6jldZ5urcBPj9G9qOg10B6bSunleVWOVtMa0rR6yrMkGZYMwxgQXMCShv+AsH3w
	eix1nUmLbRP+4dX2dsgFWGoiAzOqdCagF3hXA524fBvHN08bDMvSf7W70y4zluy1StcOHhA
	SRITjzDcg7DmOU7ncbj59BFCxHDuXQvP1vQlJxWvEOfPGrAbpGqf+NUymu2cgiPSH/A8DK7
	c8FU28spub6Hr9GsL2oo0O9E2zI/hp+1mH6Bnt1iw3r0VY25ktPf7o1zOo4x9FfLhJnSOOp
	K+fNZAmKlSRJZWjPmyGJ1szJY/rUllWrnZISwveRE8D3neWUQKrrLnmt34Gkvc1a0ZS7/TV
	iJnS4+UPuf1+7+dEC6AwpZacre4wU=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0


On Tue, Dec 08, 2026 at 10:41:26AM +0200, Andy Shevchenko wrote:
> These two paragraphs may go to the comment block after '---' line below.

They are in the message because Jonathan asked for a description of why
this one is unusual, and that description is only of use if it stays in the
log.  I can move the second one below the cut if you and he both prefer
that, and if a new version is needed anyway I will fold in the `dev`
variable at the same time so that line fits in 80 columns.


> On top of that, we may introduce a helper that does these two at once.


I will post that helper separately.  Five places repeat the block today:
kxcjk-1013, mxc4005, bmi323, st_lsm6dsx and this one; bmc150-accel is not
one of them, it also has to try ROMS and set the display label. With the
helper each of them needs one call instead of carrying the block.

The rest of that series stays on hold until the core question settles.

Thanks,
He Xin




