Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854440;
	b=UBvtDCVziRs/LDlnpn7ud4LUoFMORYl19MXzwNCV+qs1ArbPU/EIs3jnkTNXYb4KcFx8
	 8IkBv17W8w/MvY4vW3v38EfYiXsDWXBS4JqP0F5qp5DACNt7mYmOAEIWd53oa5xsv5d4b
	 CPDIApK4F3V60VPwacPjnvZp9GDFf3j15lU1nFGPdR/Jm1nkIiGe4FJ7IL6tdPM8xWpWI
	 9PwhWIymaRX04sZnv4mQf53VMX2gjG4FnAg4rpsav1KUX1M0n6qz5EdQt79kwH7sm8aYW
	 71prDgXbAi4r6rhIHPfqKkmD7ORuZ2Twj8fBVfrEhTC3ImL8+pG0Rvts/Cr92KoS6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854440;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:From:To:Cc:Subject:X-OQ-MSGID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YrKxy4tu1UcW9Nd3HOUEqVVLUmz+81BgcdFGJNEDxN4=;
	b=Lh3JOSHh3K7AMnpnPpS8VlU204y5fla+fZrQv97unou2HhMLD/2hi2/tCKx/LeE4u7hr
	 /VKOFheT+o31qbeX+hjOH8Sr5XiVjKqcsqW4JxMgXM+sUpNbBb4F76AbE6i4Eiga73NOg
	 p8Y9RHTzODl8xVON0+tgjSfkZNs4RRXPMXVRWax3KPfhOExHacqq86qd1nIwJZL+obn8d
	 o0LAZlfJAzR1Qh9zS9M8g4Kt8Ux8ngqkEskKtObO8V7E/Iu49X/DJWrnkOOr0YlCqGP/7
	 /EviB2EqxPodRNtJ0AxOX1er+/KLFFQmZ1pdInKagCNfSSxhoZnNuUegJnJT4oIXohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FyTSWo9D;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075CC606A31A;
	Mon, 21 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FyTSWo9D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797854431; bh=YrKxy4tu1UcW9Nd3HOUEqVVLUmz+81BgcdFGJNEDxN4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FyTSWo9DJdwc/wYO/mykzgnse5Lmbo1Trnsi8vewQg4eD3NaWhrzcJnpswOcGcV0R
	 rblA9fNH9qK6PWl1qX2/NEJxGsNdUfS3fHTALAE7JgU/GmMwhZAKCkHbCxJ2Zouiq1
	 jUm0+MMXPRhZ0BzHF1Y3wu2eyUYafptPpMp1dO5M=
Received: from fedora ([122.191.224.171])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 1B920BC; Mon, 21 Dec 2026 20:00:27 +0800
X-QQ-mid: xmsmtpt1797854427twmyeyqv0
Message-ID: <tencent_B1C0002485A14434034B2B1EA2CB819AA908@qq.com>
X-QQ-XMAILINFO: MhuDRcyZD1zbKjhOtl272mACFns8oS+mRRr+YREKBGrpi+pnavMdg7GPlzk4Bf
	 Oi1j9IBC6WifCAZHnUhyYZ5LWVlWXn0vsIlLCDm3anzljglUIyTRXL3PiP5p3bDb6lRnuJbK8ECI
	 SHj8jaiRXbjrF4vAXBcJl/2JvnW0w1CGgl7k8hcdrUtwXuhfEn9LX673tbuxOf1ayYf2szgQNJbT
	 47Bzu8NnrqaL11qGIlIUhNYxCIJpXmyaJHQghTKM0UtmenJX16uha5sIWtxALy8McjrYuG1/xrMw
	 +3Ytbl34wsLvSi9iNa2tM07MjxsvEbhYB7Uw0hDLuBVXsmsUb4AkEQDk7Cmi7Lr2GnYtH2j04QC7
	 RgrLjfkrCeg2M9jG4Vsr6ea+6YOIvTfkXVlmQ8FXWpR7F60BfDYlL4TFnBElkj0qjlMexxkW8up5
	 q/Em5YJ97sPmI3gxhYDRrvJrSA85iHIOroFVroKCrPrSe8/lwuQ8BvEmEA/khOQhdcwooE4virxF
	 P5fOfaTni0F0oQ8nF59ZhX1szmlCHN3ek+cDwwI7ewqrkmCcbFZVwBQIf4seXltF2tWMmEgEROXK
	 BY6sGW5O3zgTI2bMNcRp8ESczK7/zvN2zbnvDEFN/cvepWJp9hfjGmJSz2OlN5N/VjdSuNE+attQ
	 hmfcr3IfOjvSFADbgzqTkfK0WR6GK4JNtkFkAVMJdcBWR2K1tsFt4IiwRfkRRgb7qCRdUD5D730E
	 2alK7dD4ba/ONNfxVOTuvYQupebbkAZLPTF3VAkbe9My0VxZuDYfK0/z8iL7yq2Z246WYpVVGp07
	 SmKWfHtVBYKpp05v2Va/dfPcFGEVDXwKg5Bo3ueEWJq1W/B6ZBc+YseuSmTDCdNsQvtySfbhNXv4
	 FNbq4a5LsXfzvJyfE94lmp+twYWi1UMgjmnxhBwIYPdHOsaMvQPuRJnz0Kz7b7Fpqxhun5vvMRRQ
	 15TLke2hqwccuRYUbt8WDjxOJ+Pv0M598RQ3h4FUUAqc1oFbFnDbz8dKk8VpU+uJBwOFcsi/qiO8
	 rAUZmLJpj+ZkOdMS8XWIyXIoCrGDQHiMLUMgwVPjE2wCF2yMqLTVyBAHaVY5UpQyVp0rb7VuMM11
	 7f0gyyMVAEWsgE0fo8MkCZ2JL5E6KgDvmbmNPIKML9GvidWm4=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Date: Mon, 21 Dec 2026 20:00:08 +0800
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
X-OQ-MSGID: <20261221200008.3f820043@fedora>
In-Reply-To: <df04ae86-f86e-4939-a9e0-41fd955c608f@kernel.org>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
	<20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
	<20261218-balcony-preachy-ce9fa28677f5@spud>
	<tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
	<20261221-arcane-termite-of-prestige-81caa6@quoll>
	<tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
	<5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
	<tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
	<f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
	<tencent_2F206AAA1C8068A13B91C6C0D0CA97284606@qq.com>
	<df04ae86-f86e-4939-a9e0-41fd955c608f@kernel.org>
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

On Mon, 21 Dec 2026 12:38:44 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> It is a completely standard requirement, mentioned on the lists many
> times already, one of the easier ways to fulfill the known identity.

As an alternative to a keyring signature, my public record under this
handle and email is on GitHub (https://github.com/NanamiKite), with
public projects and upstream contributions to Hamlib, libwacom, and
the kernel.

Does this suffice, or what non-PGP alternative would you accept?

Best regards,
NanamiKite

