Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309256;
	b=pQKnG1eAduF6esdOl6oolHh0xIxa3Sqy+r+VLgP7kjXCDdr5OnmkE+BZ+fxGMDdl+z3F
	 KIg3m/Zv2l0V70M5urLh0XxIsWgjPZ/82moXdRBeJbdL9J6aElcAj15qcChJ+AzaUp/dF
	 X6wsLpE/kZroVNFYQWrzNvcxfIiONKhLAoZQupLcdSfQul0Pltf32R6PCxiDh8GJjhlRc
	 lz85z8R8qjIq5fhT+3lf5E6hH5v9S7t2N7H0TYVPPJoPT6kpqKsjsqerTq+/J48/JBeUV
	 PxZZaSvLNqwb4+D/LwuYw6uj0mgIjArlEEw7S1RVynEpgXHntxd5v7RnKTke7fi+Bjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309256;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=6aK5dGg6tMJMGDX2/QAJB22ZZVZ9RKvfiDVHvnnfzus=;
	b=gxYsfNY8Z4fyQwWFmBDeBNBst3oDXnqWbYIKxuTcK8qODubIGmSm2tkyv4TV7FW7jK2e
	 aMCfoP+P03gMGq0zQuTl3bhzv+dFo3K9+pjy0dNcEy+PTphQ5QidQzYnk/PzXhA0g9f4v
	 EZRWH4cHCyLAG+F5UCnChvWdGD/pxFm8T9oHFb84Ww1ienwhz33bCdV1xGjGlqyo+ZRDo
	 NP3zEzLwXUR1L1rI14aw1dREQ66ru2dDNgLvvVttIG4bzQmbY4NuOpUOJeoZ97coqOzEB
	 dvrbTDh1rdMKePkexTv1aHy2Lf9Hlfl8umJ4/212oXRUPeRfnVRv+ArcgeSYi+2V0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690FD606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 14:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
X-QQ-mid: zesmtpip4t1796309209te701a57f
X-QQ-Originating-IP: 7rzkJTuLpJuepPhR6Yao5jp7/9OKHwQsvrAxkpsfvYo=
Received: from [IPV6:240e:305:89c7:ec18:8489:a ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 22:46:47 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17018615331734738254
Message-ID: <05762C6E94144930+3fe25162-a8b4-4336-9d6b-478f3430caa4@hexin.host>
Date: Thu, 3 Dec 2026 22:46:47 +0800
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
 <6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
 <axFARwOfqH7fq864@ashevche-desk.local>
Content-Language: en-US
From: He Xin <hexin@hexin.host>
In-Reply-To: <axFARwOfqH7fq864@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:hexin.host:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NAeO0+xU6W76UHGoOU2IfCeGg59citL6lWQgLuMnZeD2PPmX1UxBJtPR
	siCqtDaymLzAbr+xuuKNVv2KcGhmLZKXdzo0cJQ0YSXoOE7JGjvgJVXCBqHHDfPi0+j8g4O
	4TAlG/b+FRfjfOnQP6V5qMVoJgPWxo75b1R6NP7sbyGbozzVpsyRXJaoHSHZugOubRilUuK
	CVgh+k4TAc4WMRYDyFk8OR7duy0Kht9/W0/AX5vcDyh4Ack/hdFVAbSGX0/C36eDP51uX/N
	lVtjv0I8FXDnRoIRhTOGENQzjZsXsyLJ4BUg6ik+qT0NKDuk6Z8ZzCEmEOYlbSL2UOiCDDN
	l4PBcOzlSkpO0mejLzvATv3YgfnTPRl/6cRXSv9+Wp2KZ9E7aYvtVcJO22ZHFt9J1b+1L2b
	M/LEg2oFEhOjD3ulsz7I7Aiy0Ni3DLQ4NSEk9NojrtMh7jRMnUC0Bh4OibaSLNGIcikdyQT
	1e8ulArGjLPg5VxrLlt+UXNHLr0nOoDcSth3Pxt6tuBqcP7vr/6sqnQmCZ1o6TVQKdgJhzh
	LbVaKjuBtvyqBpLGa7MJTNnF55gVK7bUkBa7xQZIhYdWSg9CBSoJofbIu7HQUQJNCJjcshl
	xGl7O1CWlVjV6CGCljX+Eze+2wOxggAwnysl2RDSaXqbpTQaUzocMReo5uv4DEjNXHkAh5f
	Sq9smP655cRKQUvQxMybKSakey/pCxODuYgsAjqklBpnYsz8kKzG15eKKA8/2DOhrMx3MLE
	21sCeyMty4yRjHb7bo/x8USkuGq+wiIvy6vvJXNmS8YsE0nB+ltXo/eDU1k0Yic6fPyO38Q
	Vh5FbNZC3SKtz8haDa6pZ4p0B6rKhB2S97QrOMuJhSWMIuI3dGJwhWm6Fmw5pSH/fNnbi2o
	We4SaeLGkMGX2Btxp8xvBBDEEo+2MAc0UH8TPuSdxwHjY/HBAetpWqTp66yH1wRll18nqvD
	IVFXPyb7BFQCxxmhuqNFv4G69/k9D/TnalNvUK3m9hPDhpYXRk0fMPtwe2JUlPJ+/KDzYce
	1rl9bcSA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0


> The question implied was that: Is that firmware already in the wild?


Yes, a lot of equipment had already been shipped before I took over.


Thanks,
He Xin


