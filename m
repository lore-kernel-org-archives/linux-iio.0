Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696454;
	b=kaE1el2go2qX+Xh/k+UslLekrl23HhKqwWatK4MbrSl/ZA3tqAkaXSM8psX6h66i3pJd
	 xysHw55DJtXVGNCTgiDSgnzpLhk9GiutepnHa/5qfYs+YRQDAZ4SlR2wfkURGpx7EXlvv
	 5Bi39lxAJdcvQV5n8lMcONO75KB8LoGIIdXGpBYsSkEYidoYZDooK28HbAyfCp8i0u7I2
	 F6ym5pIV9bE+fXxO59l20mqNLsrqF2XayQUBkuUlmIyFjT0HidS+VoRX9c+3AAEuwk0DI
	 91HxlA2eW8jF6s7jhWjinpWczaBish2L/egKN3L5to4txflc3w+GeIkf3QBdaYoGiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696454;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=;
	b=LhulpE9hoSTWp8tbuYCn013wsu5xEVmRZSsBzudHfXdn314n35EQEnDhRzxMjCx6YhXi
	 /sr89V7x0M0CNUPqxRHsv4LsPkyAfupaPUxVVuP6AHuG7d4U1EPhWt60r9MN97uWDkgJR
	 Sp+4oSzt4TQPukd+qWqtOABaBne0oTPcoS3Ibkf1teoIFEmCDFXqlsylqjZO3qMgqlJWQ
	 YwDrvaZKc+jf6fNpw2ZvHkV0C12LumiTAmqHX1G1reT/d4+WCPGcNtL6agWdDUkuvNTr4
	 dwi+GEU1vWnHuDSH/RAPWTynYLsGGNUtkPMl8EIBLNK2g8nkeyhLHUn/wbj9i7kuOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ir3dtQpF;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=KlklcPmf;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60AC606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 02:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ir3dtQpF;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=KlklcPmf
DKIM-Signature: a=rsa-sha256; b=ir3dtQpFDOyO+xdXXuh1A4yGJqad9IK6ioPnpMBKNWGN2RNsHZNkZAJ8HCdPMrVUt479QYxYDysHPqGoHYILvsZOU8NZ7WpijTXRmsI7/HuW79PHzjmhk2KXyy5bGZd4b+ln4ydYIzT5HLK4mtGaNXXEmTi/SOT5XsJBrxVtD83U6MVkSc2PAN1SUoE7omVCV5hiTfgsS9Wbfux/EA+SgGJifNor0H4/Xv+UVabJBLXqnB2y2rNcA0QXX1dUoF61WOYDqk51CA9fM0h7Q7WT7BAa8ZHo2ZIQeo4ye8K0l20SS4NmbGuHsG8VsnkTHcA3tKai6aZ8p+hcPxOfLy2XyA==; s=purelymail1; d=jakkapong.dev; v=1; bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=KlklcPmfNcmyUef0x0mU7TVZG35Nf59pNbJkGz8p3A6M/pWEqQ7ZiH/OvaBIGibNFGp+kJyRg6rbVGfRjJE9e0gBVLdI1cMNvEkvrqCEI+vPpML9kAfr8mhzL+H9NPsX2aBrw7PzCDJBO85CVjtP/iTlQmvHuNqM+7qu+enqiCyiOG7YpwHCYssdpi2mx5h80/dPUiU1a1dLwfL229iwLCENK+NF9/2gQxBaa/JXpncSwynJy3waqJmXRPfufuiov/WLQair+UnvSDittPb/nG/5mdwvLUpvKywP/ewrfDtgZm83IE/aGyz0fhR6TpeYao+VDZQR9OycTiFi43b+yg==; s=purelymail1; d=purelymail.com; v=1; bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 796573644;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 02:20:37 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:20:32 +0700
Message-Id: <DNEZQAB6JQ9S.2DNPH3ZRS9ORR@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>, <andy@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Conor Dooley" <conor@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204-freeload-dish-f924feabc1d1@spud>
In-Reply-To: <20261204-freeload-dish-f924feabc1d1@spud>

On Fri Dec 4, 2026 at 11:56 PM +07, Conor Dooley wrote:
> On Fri, Dec 04, 2026 at 06:02:13PM +0700, Jakkapong Saksrisuwan wrote:
>> The MCP3302 and MCP3304 are 13-bit output (12 data bits plus sign)
>> pseudo-differential ADCs sharing the channel configuration of the
>> MCP3204 and MCP3208. Add their compatibles to the family binding.
>
> Please provide an explanation for why fallback compatibles cannot be
> used.
>
No compatible fallback, MCP3204/08 take the same command but missing
sign bit on return where MCP3302/04 need two's compliment.

MCP3301 is missing Din config, it would not be able to interrogate
multi-channels need of MCP3302/04.

Best regards,
Jakkapong Saksrisuwan
