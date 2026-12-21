Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852932;
	b=Dvw6qE6JD2/twaLdLtoY7/9gm4qk1oRUPOnOnLDgIwJMW5aNdQXyd2nS9th5aWF9IIvz
	 O7bjv8GcEblZLdf6cZ0/QBTPFl8OH1d/R9otm3XLHIrKr4rMmgV1KkFh5hjMAZ/MjzXmT
	 SShQ8VtzT21z3mCjOWgGxEEBS9hJFFwK5K2JIqW6X8eLSYypltilZ85jKjdWSu/QVRwEI
	 pzDOLjOwz8Qxd6yf/603Tfu9FNe+RZFDmNSgw2JfLnIQh4nsIfSStzgoIOKRorFrOi+b0
	 MVQRDH7agYjscAZH5zFCu8Am3tGnfJPJE93tzafnvd3pivJECIyv1ApW19NnpuLzOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852932;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:From:To:Cc:Subject:X-OQ-MSGID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0/HliKKV6JYhu9a+QRSXRGwYFg5BUX9+K3SB8zFdGAk=;
	b=efCo4wLzRDdWyH0LcJRRZCpTlE6vgv0cEbpU+YcrpY+kx1KifZg9IjpWlzkf9KPOITRB
	 R746ZBDs0W+xOKyzBD3U4mdJAu10ee99GVLoq6DbPKi0+V/hv42mdCiA6DQJjSWhcGpK9
	 q7dJD5pB3yWUWrPD08xavdP+6Knsmz4W85ywORtwb20LodeUmVutvEDgDreAf/dZck4ef
	 /yycxQxLEFY4AFq1trCs93yC3qy1XC7bKyL3TY6yroDbyJm4SEjrfzweMG5EONQJprYM/
	 X6/BmMzJmZo29t9fRMaiuRk7XsoRd5s2B8ewOc4E6T/i9ZCY0m6JVzmZn9nrh7pAXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fBXB8rUp;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AFC606A332;
	Mon, 21 Dec 2026 11:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AFC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fBXB8rUp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797852927; bh=0/HliKKV6JYhu9a+QRSXRGwYFg5BUX9+K3SB8zFdGAk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fBXB8rUpCplnEXko4O8bNPXK5CZKiOOnGFTsmzAnZp6RjrxhkRTQPwDXytecsl2kw
	 JatOIBtjEmxncjgPupdE3+Lff/V2OezEispq/BqyQro55kw1/ERjcubNCtG4I4JLSz
	 rInpEiQ+pZoLSI48XEW1NN+Ui2MHPdjHqfDWVC0o=
Received: from fedora ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 8D81AC96; Mon, 21 Dec 2026 19:35:24 +0800
X-QQ-mid: xmsmtpt1797852924t0i80byri
Message-ID: <tencent_2F206AAA1C8068A13B91C6C0D0CA97284606@qq.com>
X-QQ-XMAILINFO: No7DFzN00JnRNpZJSuMaXVw+UccfMyjIf6BuoADGHqSo69EkoN+8f7hnkgYffq
	 0SIkrk5mjIA/SiCl7/ME847eOXC0zHisEkfGDOH2VukdG2naM/2aYYQ7vYcZFtlV9Zt8uFJqc3q3
	 ZG+SIKlP9NkOzreOuwaWMhwxnwIEERP2mgIri8EH2oxPnST4lTxiFZggA0gR1B0++7D/uZJvn5yF
	 KN/88fiJI7nHbm803fMOkUNg2cZP+ZB5J49GHaoRHNqboqE7WsTwKmw4tKZnBzNeqw1U/69+e6X1
	 6sjw4oZWAnwtgkR7yuHZdfkHSXCPbcKECY3uXCjcp0nZZTYr5wCCOdWMZp3h1qxycIqNKJwvRT2O
	 6AaRy7CbQOWuS94JkluEu9GeYqIRoF3F++ct7S03GPdI2upXb+3LaK1lgbeRyhEc5BncUr/2x3oj
	 xbfYdByttVigqX1Y1yjrKsSmzsjOkJpZlSXcO+kRr7xWFpKiHU81YTKJE01im7Ivlu1UEqxWK7zf
	 9L0kIIs1p9oy2IY95v4UFkzjU+G7qyhS8OxtZANaPt2fkN4yf6qEPKOXjzBMxVo9qxXG4CyZK3Hh
	 sltNaxSkXMyhaYbYJ4fMsMXXDZrhYzGs8JvfbE4Htk+TOvP/qZ7xsRfSA55u3CZFMsEE18SaqsO4
	 9h6JzxxPUDgzmCJYgJ1F0l1L6R/emY01IjRc546MIQxisZLgyMciZCYADh9A7jplUfGklcnGHb5K
	 M2rb/L5TIj0c2pkKl4aqrTXRFFZf1bUv04rbpexGN6G+b/RN9qBDx3IPc8Y6vGGgjslhI8eTgusu
	 tt5CDASjuHCH2ZRsCvPKGRMSjEHZy9hsIbkBQOD/x0IO98xl8s916Cr4B8OZDkHwy9OWQj0QRcTv
	 qwl7VMNF088cqf2ifLXfqFfYRO15QjY0T3KaADTfBM3YtGEflxK/GVaKkl+FAN1oksUWeJYnt9UH
	 hvtuCo4w176GOfdJG6eEIQkvlJC9QZU9Ycrff//hthZbTfxXP32DcdPN2Se9GhcdTLS9prr3iNc7
	 yKi8AON2ku2S0L8I+XeEknJqDkYlT4WHX8DlszI4iXKmiQLbdJTjvAxrRwYZBsJsZ+N1uiRg==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Date: Mon, 21 Dec 2026 19:35:03 +0800
From: NanamiKite <nanami@yosoro.hk>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Siratul Islam <siratul.islam@linux.dev>, Uwe
 =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
X-OQ-MSGID: <20261221193503.438e4d69@fedora>
In-Reply-To: <f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
	<20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
	<20261218-balcony-preachy-ce9fa28677f5@spud>
	<tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
	<20261221-arcane-termite-of-prestige-81caa6@quoll>
	<tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
	<5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
	<tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
	<f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 12:21:30 +0100, Krzysztof Kozlowski
<krzk@kernel.org> wrote:
> That's a fresh commit from month ago, so how is it long standing?

Those two kernel commits are recent. The handle itself has been used
publicly outside the kernel for much longer; those commits were only
mentioned to show it is already used upstream.

> Sure, no problem, that is fine, so please point me to a signature by
> any person from kernel keyring which verified your known identity.

I do not have a signature from anyone in the kernel keyring, and
that is not a standard requirement for patch submissions. I stand
behind the DCO under this identity.

Best regards,
NanamiKite

