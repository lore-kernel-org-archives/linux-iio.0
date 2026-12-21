Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851217;
	b=GlFHhAnm+O8MtEbR+ZlBOeDR+yKfgH3cMNKLiOF4/6Z848AIp7ObsCwLFskLKB/wvfId
	 F8uAWWigf2FBQWFVq2ZignYiZ7LcgJURVdvolGtXKJn30Fh681Os+JbzU6ZpBj2dMugW0
	 qXutJVEmTjTfBMCrxofSXd6hEb5jA7hjbPtguFkrkOMIHDzPJnEeIdqiC1z73C5YOoqB9
	 B9D/COKbemdIXjTFxJY91NqDb33Hjkg8Rw7OymsUazQGSvqhVgGLe/KqxQtG8CcuVAbR8
	 mes8+BlM7c5slrRwEr6S3RsZ6qnxHObDlNgyvuZhuAIi84Ql798xVIWTXOCgYmOG/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851217;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:From:To:Cc:Subject:X-OQ-MSGID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wlbns7DzDtStwY6L36oUXXo+5nvMRPDI//QxuxcuWGU=;
	b=O5U7EnI0biYyOCBECGXI7vHScAdXUwI9/fLZGiYdX9yMJVofWfkhNxEZA3/Qn7HCZ9OL
	 y5TG1Lg5rHlh19cBF8/j925Mjf7z00pS0F9Dfjol6vwexKGN2ciB2xl1Br+OGS60dGbVO
	 vrZt5ePPTEwq7CjNELRsblBgJriW5eF6f8/sNAH+wPsktjm9vtri2oURVxBTHRDW2Yu/q
	 Rzramd8LrGFkj1y5eCjCWWuu2HL8hE2oTaABjeRaDGGVLlLr1o5PkyvdDsSrX0OX61dns
	 6cRCrNwOPHCxtrld9srBByhDnnnK+KdM+3hoymb2vhZLUo528kuGlS2j2XG5KDB9VCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rOquxi7f;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE603606A31A;
	Mon, 21 Dec 2026 11:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE603606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rOquxi7f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797851206; bh=Wlbns7DzDtStwY6L36oUXXo+5nvMRPDI//QxuxcuWGU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=rOquxi7fFAGBu0UjVwCK6h334Fz3fn5VXo7FGBlv0Upa6a3xVJDMBhSggnRKEi8wr
	 4Iiw3Dj0YrOhAw+QbgSwniEXgWpcwBIns6u1fkFXT/q5cAJFW20hIQQ+zXhO0osoga
	 gr60nU+GILEcLc3JFjJMq6dXlxy4K2AHa5Mnh2OA=
Received: from fedora ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 1AA9FA99; Mon, 21 Dec 2026 19:06:42 +0800
X-QQ-mid: xmsmtpt1797851202tolsv8y3p
Message-ID: <tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XbZLRhQghWUrX8X9gqCzNnvc5TCeFmRIRkJqVYh5fjKEk9woXJy
	 G3gAOTtLxVjIXMYdEgzWi8YSFzS4INWCATB2abYMzssLLnkS1mW1ZkjY43DO2ifoMQ1jA27hHUqT
	 fbSz/0j3DAApUKV4WR2riw73mS/vO33n8I81PUQNz/WfBfSuGG1ZJHQG20fBZ+jTnzAogxzcxoi6
	 IMKKx4yfs3ltFh6z8lH9f0u/TQVehFsFi0gCghlIhoMen/8mIOZ5k6N8z9uia2wHEccbsYpd7JAW
	 QCY+OX36adr6C4HNC+NSDl6FxUhyOnx+ZaTUf8n7AMHmag568rQdIHiw1h7HMUfOIuoUt/QWqB8S
	 t43dGZLIDbZxfbtKWhpgPMpXMLy+lWzLNO9YCcE6gDWQIn4uMmWkYH3vUcmtXC9GhbTCDrINmUes
	 E2ILDVVmINNnr/z67QbtgekpDY7C1fPqgnb+L5YByBHinHNSH6cAuC3YD1fBvxo0+XRe+Ij0TAg3
	 pI+MqC5QvvtqySi+SrGGiL1AQuwVSG0CgMNGAm6nz557vobt+JdZ4kLmjQKUNnhDqD3OQ+mA/Y6N
	 xsp+CeV/Wv1Td7PjaWUxd2tcgYswF9V8Y8Zowly35jyBNGXHtifseYOt6Fz5oij1ofpWc+lEUDGO
	 YHKftXgvkv5dCR7Nn+yzKL/TRfit3q5XNjpbCdqgf4R1/xnx0i81nMzLKUaqPMW/v6bZStuJK7Yn
	 yFW+aRxhV5neGc5P3RuO18fc6KDdQe/E/s5Mev8nNVCWs6UsPYJpxkQeRnAPjIF/qi3JEDSDGGqE
	 56UQpC7xhWMvMPG1ucboHU3DwJY0O3IFA7nlRHSfTLWD+Kmi2qmrbDir8v/ORv2CblpOI017F2oU
	 naFkwFnz1gynmv+lU7Fsh9ar6Te7/wbm+ogAZ+b7l+vVRAGeUFN7CyAzI+M8cESxX0JQa+2oLFqI
	 yotaJeAha3VIWIshcWGjyBh5fXcG9CayqBQvrybkHZqbkzY9v4yoJEqNnSWHDnRAfcxjCoD2f+c3
	 A4SJjgen6paDdlH5xcyA8QFKksg7f796snJ8qQosTRQpqpN/WAfjvu9NnfiwpT+exTYsLQXmqmsY
	 HzBYVv
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Date: Mon, 21 Dec 2026 19:05:31 +0800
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
X-OQ-MSGID: <20261221190531.33732525@fedora>
In-Reply-To: <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
 <20261218-balcony-preachy-ce9fa28677f5@spud>
 <tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
 <20261221-arcane-termite-of-prestige-81caa6@quoll>
 <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
 <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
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

On Mon, 21 Dec 2026 10:44:33 +0100, Krzysztof Kozlowski
<krzk@kernel.org> wrote:
> Your message clearly suggests that it was some identity to be used,
> not full name. Google seems to support that

Hi Krzysztof,

As a Google search shows, NanamiKite is a long-standing, traceable
public identity that I consistently use across my open-source work.

It is also the same identity under which my Linux kernel patches are
publicly tracked in subsystem development trees:

- i2c: i801: Add support for Intel Lunar Lake-M (i2c/i2c-2)
- drivers/platform/x86/intel/hid.c (H3C MegaBook 14, review-ilpo-next)

Per submitting-patches (commit d4563201f33a), a known identity is
sufficient for the DCO, and I stand behind the certification under
this identity.

Best regards,
NanamiKite

