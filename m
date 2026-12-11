Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032997;
	b=AuVpkEj0AZ8GFelQCmNYOJcB8QGFThWo4PumP+HkPkBRYY4q2x0ute0PzAvKFnvfqdwx
	 uvH3l5qK8BxGU+FhVKEXgIea1J7bjQ66Na/RFYpz3H2wElPVm7esk0HPlhqNxNNAsVXCg
	 arPvsR62SARE+y0il//44rUB0+7M7IlSYCXl7biSkhF9vou0JxHU7QQffxCGk65i5nv/B
	 eh7nKuPYq0ewaXl0N5m5iIXQdo7xpjnU6/rIHlh7jd3BaQVqhn1cHSQLXgtjrnwRvbBJB
	 01dhH/wWEgjnDEftEPssZXomE3CYzgzAAOg8yd2zQfvVVn2W8mgIuHrAWyIlM7S7WYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
	b=y3zorQfnpiybbYCLU2eJKr6OfBwm0gbF1a+sSR0df29S1j60WuQAARn4jCr/R0Ag5inE
	 KIYtiHoCkzHDu47GJgDRD+Gn/wVLBOiAYyehxFOmP61uze9lQiPuPexN2OitLxBVwWu02
	 wPk3PnHMO9e0AJOvWdA9wHvUhPaDV2DN77TfujVDsXz6KqLrG+gdyKTx7B1+emdHJdr8p
	 HeSkam23NsndwVzzqIBqPVb4bDPp6XuBvv2J48kHvOg6mT6uyC/AKhtNeCeK5u8vrQ1E2
	 axljXGkQQcl4m4b3oOB3wixJNUw+IzHE0sQj0+Dey8vxnKbO0EPiXjVHxdI5vneUPzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkD5JIA9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43538606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 23:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43538606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkD5JIA9
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f01bc8f363so41340e0c.0
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 15:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797032996; cv=none;
        d=google.com; s=arc-20260327;
        b=a88s3bXyI0x+RooZ8eCYmtO0NNrMN6vGfzEtbwsDMbh0BYWPmscRjRXSldakkpfWhU
         RUo4+qojVKruqBmuCt9e4U6PlubTbzE05WbKLykOWoG693A0vBiSgtmBgg9a81UcJiRm
         vawT34Z0iNqBwSUVFWk6nJsLym8ebL6DSd+RI4Elh6+tneFToFSOlN0pLW29agrSX3j+
         Cmdfkyuhw6EOYmuqdhmpU9wbSqsjUb/R9h33W0jot/uXxFg1KIwwu0O5JPvQVdbqm9CW
         hXzBLrM611d4S4T5qhKmRN7PF3PMIdNPmaB9igIi/bhbRj0Zj5gn/XcaywSg4U9mkjc9
         lt8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        fh=yBA+NyGLZDuRsmNmY0iO7GGuO3Ul/8SlMLdWy93tGSU=;
        b=T6p1ujaqSxjJ+ooObBLB5yytJHWiLZ69zieCKuNTBZSEaJhx3APBSOHrFPt+vjvUNV
         DsonVMJ43UDHJFCTFb6lIhrbfhvLjUYT5sgOqcteNlusDQZPWzQc6S6oKYTjaxECSfLb
         vdrxbjl5hj9oyULkb2+EyQCmtNYbpb2/ekrCZ0xg0YVJvroQ7743MX6GUFcemmFHOf+X
         aJ1zXD+3Ihd23rp7qkdidQObqzQBXAeFFKn0tuctj1JolUjcXmv5uantV44iRqpMCBZ0
         gIqER6LgINvZgp4jqHyMf6F/uvmsXJqUianN1ymr4o/sq0hVXDOvgDSoLmJb82VTEbXa
         3MHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797032996; x=1797637796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        b=ZkD5JIA9BONGku2DQcOB+S+RxfzdeNygaZg6XhKIOURw24o8MGPjJf6EpPev05tvwa
         PuGolN1H6TE7BUeOwdqjq/wWd2e17J/C9TO1ZENtO+9P56voDd79CIMmjmlmVbAMM+mA
         2Bqa1Ey1J32DyF0fN9DwZyrA1h7XAnQ050BaZ51TtXHb0+LdQ2oV/hPr3e/uIMt+rnDv
         Wa9ASCIcf37z06tpBv1iZ+WrVJmPEQSB4uTB4ejYr4hhYeZMsMwUC0hbLUhDL104PItg
         bN/L18mQhaY0WSXfd1yAAptppiouy+9t8XpVRYDWLbuFwRLfDCVblXFvBC71SJ95hR71
         fA+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797032996; x=1797637796;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        b=wLt1i7SOwJeU+eOiQLJA2RxPu9q6fN3iFTKrbFZ2V1ronOCRNjUhW82keA8qMs1Kyq
         Q3ccbhO6a8JG2gYfCAi7BF80F6vC+rLJIE+9FGSqdGMRItmpUaR6zoqoUhR3wferoyE/
         d6kqp9mGfrufiH23ygAhr3UO+ysYUiymb/nW4aSqfeNHYVIRokH9oOW8UC6YeSyyPjmi
         g3/Gsvemp4T0HStmu7UBu7VO5FKcDewOKB5potBG3lUdVomZNiwUx6oiBQhxAVYZUfts
         7bE/qswNe9S2Ew6vuUN6TCc0wKZ890Maf6juK3DEd+uaAKPrHMrKi/Wj2xivxEYeDXDU
         1yiw==
X-Forwarded-Encrypted: i=1; AL+hErFksWu3eL+BX8scNDe29BsC82BhgZFV/dOqw5Q4KoKjlOeZSMgtJQG4ihmt5rvPf91gmN6xB5Ou14c=@vger.kernel.org
X-Gm-Message-State: AB4q+uERXdvlwxBSPlxctaJWEv9qCbDT9kLXAZaf31/pltBLooOPTuid
	vNgQS0u8HNvk/IZybk1M+Kivpkivr0UAv1psBT3pTLE/lcXElEx5eMJZopyksveaKRyupth93sr
	QT4kC9ZVkrqbHVf+4DyeFp3ygAld9o2M=
X-Gm-Gg: AZFdTZfprz0J/NvgDAPcpMWuUgd1f5QEF8bayhDGLP03IG0Ab1eYL4kAf4grLDNnxdW
	kWt1toq8emmT1jdSKtF9g9hrgY2u5mKsv70PBKd6PYDWDR9BBJTB1I0wjYjL4i+TmhyNq+XmVb8
	5J9d5Z+cR+lBlENY3o90KQvrg3EuJpAEKjo/kWNwqioeeCFSMdxO14i5gm2bvxQOuwuE64In/QS
	WMnHdL1AL7R1YrJMPgxA2paTV/lhEhXVNy7w7AIZzj2lR6GSZQigsA9GY+E1flkQwRZbdPG3Kav
	Ja6/8acjnbzKepfoaXT39GbFE1nszd4OUsWSl7/+xt+wEp3l4LdppkA0xjQkCkcLMacUTO3IJ1u
	QIhHZMZzmIt369iWcuCidvNLr61J//TMfu7qMx/6FRjqyLblw5hBkK/j7H9Nv1yEeVx3Re7alQU
	5kXgf77MpzfCpDaBzeAQScFHK06rjQUXKpdn2+74WrlHbKIQj1Olrj70DGKIJES7kX8ELVRYVof
	goPbolLvA==
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id
 71dfb90a1353d-5f17c866f92mr424057e0c.2.1797032996179; Fri, 11 Dec 2026
 15:49:56 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com> <axxpSMcGI6vtRIHQ@ashevche-desk.local>
In-Reply-To: <axxpSMcGI6vtRIHQ@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 05:19:45 +0530
X-Gm-Features: Aa3M54pxt9tnwtHjOWUvwf3iMAjtGHdIhzO1v12J9_ADs73ZDl_o4L29PoHG43g
Message-ID: <CANGTaSrzUwXvw5b+g78Yc=UL3YN=yvHYFMrcx8NO6A9+a2zFgA@mail.gmail.com>
Subject: Re: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, the earlier copies did not reach the lists.
Sorry for the duplicates.

On Sat, Dec 12, 2026 at 02:51 AM, Andy Shevchenko wrote:
> Same issue with the commit message.

Understood, and sorry for the noise. In v2 the commit messages will
only describe the bug and the fix; the notes on how each bug was found
and tested, and the note on the AI assistant, move below the --- line.

> Also, why is this being a separate series?  It seems most of the patches you
> sent are related by addressing the same problem (or almost the same), no?

Yes. tmp006, tmp007, hmc5843 and adxl313 all index a sampling frequency
table with a register field that is not range checked, so v2 will send
them as one series with a cover letter. ads1100 (runtime PM at unbind)
and tsl2583 (defaults loaded after the device is registered) are
different problems, so I would keep those two separate, unless you
prefer otherwise.
