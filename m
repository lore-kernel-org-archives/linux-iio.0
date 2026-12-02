Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178232;
	b=nmVMoW1jmkXmgtP+WtHlA317DlrnpvkVvkF5JyEaSdBGhYsn/YUZOZIt0LGFD896H7lU
	 J7ZvZ9EQ7JoNqEAtNDO6yi/tylyn4WxDmMDBByJGelqRcQUjWZmlGdcwYRFQGGcHVtNeE
	 oG6E9Lts2gDz8AdJQ/SRAP2SNSmXLRRpkjZpIIRs0W5SDwoLhH3TBVDg52i8VT6CzjJKH
	 zQiykAAfPjBjfiRcgFiW839Qk3QW8kg0P9S43D4g50AVEqnOhxCum0dS6dTrreaE84Gcf
	 6LntWCE79HRDLMlXgo2Nj/PtpRTntFDcxB3AdePTP4IF8k7s7n5Yj1UYuVeekFCG3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178232;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=+BOdWS306IsWcyz43Rb371MpBqHcdw9DvAcIxkddXvA=;
	b=MHss1pyVSN3AKqSASQ5RkXK7rqcH/jroFO+80+dsVYr1ej8/DO6jxt7xy2AP0xlY/GRe
	 eZURNIHwFBW+oFSMhgHIvVaJR310bbXAt8Ugnt0rx80VpuIpdN95qu100nXkJTlV76s0k
	 pcYG/KAbJ5V0/BGv+0x5c4Unr6G0PuFNZMiZSdDCTkqpk1JUGpg93Qo0y212kpk0LfsPA
	 5cdy4GivfsnZ2/eswbK6lGD+7y+kvvEDr1JPpq7X+67mgIMgCygf4QA6QK9wORUuIbwYZ
	 Jo9Bt53H4AJc+2p+XdqWk+xlhmWUmXEL5sWvn9nZWAHTZXDWH2h8tsP8un1Nl+6JYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35E7606A31A
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 02:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
X-QQ-mid: zesmtpip3t1796178209t0ed604c9
X-QQ-Originating-IP: F4xWxVlgyXxaikSsRWN5ZxDzqecq6S/OsoToq8cUTo4=
Received: from [IPV6:2408:8207:8430:4de1:2130: ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:23:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10805196056538422954
Message-ID: <6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
Date: Wed, 2 Dec 2026 10:23:26 +0800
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
Subject: Re: [PATCH v2 00/18] iio: accel: add mount matrix support to 18
 accelerometer drivers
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
 <aw6hFoXfVr_Up1ab@ashevche-desk.local>
Content-Language: en-US
From: He Xin <hexin@hexin.host>
In-Reply-To: <aw6hFoXfVr_Up1ab@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:hexin.host:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NAtipnnbTPeaTbGoSnG0sZ1DDuYw2/rQiUIXSR3Pf+TTbTTZqpnprrH9
	aAr2ka0XCoa5ymVVNpxP+EHC5tgZvwHPqa3hvs5dpLWxT0rUnCAB2m5zaYVwHHKEaNe/Zb0
	bRzwso2TiC27EMyhn+wO6Xj+wKSW6nQMVjQzh4Ukjuxz7n3Z4JP4U9PNdbWJ3fRTDeZVZlm
	Y9dlT1sE9wBDuF8/vXr9oLv6sA024xFsUCdvyQBewlPepvxf0KXywXyinFyP3Z/aKq66FPp
	M21ucFg7bzq0u3vRXoUm67ld2rIW3wlxsoqJ60C+7BNTMMVfLy6jrl1KoFkR1fD5Agfzj1E
	SgJg4YWCQYQhkWdTl2z3VPL/fhnuAhYSshx1aVIkNbnyazA2UPnW4jpzKbStOLF3y6yjyap
	81xWiCxZLf4IAN3sPcd4WYflpbgALFdLIN6Aj1CX6hqB9KD1iMMgr5DSev8vYdhSyCRNMw6
	yIAxG5iXbFoisN0yb8QWxkIDeXVsAT/edmaTfSYuL6MkcBmbhCawu31KDoLbIPEmMVYURh9
	UqoVQzdbhqUiG4/Z7AFNQJMpu5fuZsVkb3MQOS0rJwEz1gaPDrG47rvAeeq4B79Kxuni1yU
	jQULVCSnyuAd3CU3pUi/ubsps5HZbFLJi4X7R1lZg6NlJ3aB2sj5NUxH5mzseysVs+xOjJh
	FVCXdX8TOotlVW1tQAre/adOrOHosXclJJ35oqyC5cg400X3BzPbS5H1mXXi9P2xk5jXNhK
	tihdMUzrJou9C3ZldNc98MRenAZ90I2SPQ+ecIVfORR9IWHWZ7HfuuF6SQz/cx5/6tXYuM9
	uQ1ZA4JpuGIKBnrkJnrawulSUrGjBldaz5MjARVxWPz4hwG/gGD7wFTXJYB8ZnOa3ibwjrI
	6bYCKPP+T8FHqPgsMVvd9xE/zNW2KzGvHDWqcYwToB2vKelz4I0zvYTIKjmnNBnJqFmLxJs
	BiZiiqDHnx1x4FngP/YcoFxojMmYoEx2Hyy9qZ11C2IfbhV/1P/RgG0JuxIdj9081nq8ecn
	XaSuhVKxa/ETh79zSq
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

> So, have you tested all of them? What the hardware platforms have been tested?
One board: stk8ba50, the driver this series started from, was tested on that
board's tablet.  The other 17 are compile tested only - allmodconfig,
drivers/iio/accel, 71 objects, no warnings.  I do not have hardware for 
them,
which is why the patches are kept mechanical and independent.
> This change is questionable. Do you play with DIY boards and add locally
> SSDT or _DSD to provide mount matrix? From ACPI point of view and based
> on the comment I gave against patch 1, this requires a lot more information
> to understand what's going on here.

No, this is the board's own firmware: the DSDT is built from the platform
source tree and shipped in the BIOS image, there is no local SSDT overlay.

On the ACPI side you were right and v2 missed it.  The next revision 
reads ROTM
first and falls back to the "mount-matrix" property, which is what that
firmware describes today; the fallback is what makes the tablet usable now,
and the ROTM method can be added to the firmware later without touching the
drivers.  I am holding that revision until Jonathan answers your question on
mxc6255 about moving this into the IIO core.

Thanks,
He Xin

