Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309115;
	b=AnHxqufoWBsJMAlPsyUdd6SelY/WBftHm9dFs0UK//e5V4lz3WZUnFFd4DQHcK+wRKkF
	 bbvNc2LRdalCSAbwMMwNwy8MCm2ci1IoUwavPXtrKnVxDhv5wdZWPEXv0NBZ8eSfSjwmD
	 4QjpErrx/fX3l3atYmUHDlwCeQnrJkfa1eTcbUkdXeDQw7xMGnxWAH+8hmktSMh5MW0Pu
	 eUd0PxD4lHVlkuJyoS6gr9kbvf/tTTT33FowB3ga96t8jOvz0Mf0yszsTQENN2C6SJasg
	 mNDN0KDBDjJUqoWSHkJLw6U1omQNKzhVK0E6RSIDyWVM5oOy5KAoEDLWkC85hBkfc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3pI/RvTzC2nx0uXBHVnev6I1EHLT+K25GvzvhJZsgJs=;
	b=a6A2izMV/cc0ocJf/FxKCZsa/MdFghmBb3p4jZ6jBoUAFXJpmFVabzb+iy7neqUma+zn
	 R0Ww5h11k6B3KpkBpvSn2hFJ26ScTBierJwJyx12ZxaxrNcCQXAMQAiKVfE3NRVRqTIYb
	 ootW8JKReeZ07voYfi1iLrSnqIKueco8dzdIJq6k6GocryMZcVDhAerCk4sCkppQPhDRY
	 uNTV9OuA+B61YlfKQX2Fh1ql7VrTiq0TYDT87VNQzEK1U6MAcb1Wb645W2NhBp3NOX3OW
	 IlKEX4lRf3ZG60trH3W7KNEd4dJl/3Clqe0f2JrEPsE0in1AaFlJ+vWaUz97QHZ4OqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfueRcxp;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F025606A33D
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 14:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F025606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfueRcxp
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12054307eec.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 06:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309114; x=1796913914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pI/RvTzC2nx0uXBHVnev6I1EHLT+K25GvzvhJZsgJs=;
        b=gfueRcxplSVRMNbZEXJN/TCGWPDdu4T5QARj3ZDEp/vLoeCxMm+t9l4Lql05NuTXQV
         rF0fTJBli4m3dLbWukTGLNFs7CBYGbtXjq8PR8M5+4P7/7lmshqwWLqt+r0b5vkx7/jA
         L6+3Cq3HbFw9cJTc6ozXcNZReZdwApTspH/fv+CXNT8ZJLYV4QBF8ii7Q+hN4PYORD5Q
         G9mW6N3x2LvDfdtW4uapMPNrG7aPYg/uuHzRYaR6wqiEHpx/uyuOHPVVU9qgCUqTaFH4
         D+JPvmBiW4mmllEGNfPSs/h2osyAJrtCSLYXiXKRK0kvi0I/SMM0Y2yumKjYxNRUiDAJ
         KgIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309114; x=1796913914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pI/RvTzC2nx0uXBHVnev6I1EHLT+K25GvzvhJZsgJs=;
        b=nh9fUTtRzpFEq8mPzJXbABYirJCzK909yC67PBpzYeG6t3B4oIJhP4aXDa801c9N8p
         M2xCtJ36MT+ibDrMaoNyvM63orXvOKwpywYjPulf96MddGMg/RCgY96E3JE25dtwwBIj
         YPBSNytfnjYlaF0XNcT1TZKuE/EpCKpeNNJib9oNMjHlypH/2FJFQYu9FVgNuYMzjAZ4
         t30Bg6NS3d4NbQYvIyZkE2j0kDZdVdLc9gGxr/mk9rW4mAUoY8cVprJRZQ0NWwP9TL9Q
         NyzFP8xxEkoK6WjaxylpW8zH8CyLDpAsKdUlOD0L8xSof7iiE6t0+//WwVPduFm7mGS6
         GbDg==
X-Gm-Message-State: APuU4Z+CN8CG1mP2n+HIf6iNGtcqXM0LEvAjz7dS9GxMvoAjhIr6vy/n
	leCqCIi3TSXHDcM5ikPsHXcxu8QsLuzaf/JQNneUfbo82s/nH3taWovT
X-Gm-Gg: AZFdTZcFV5y7Al659/Pq00w8h1P3yGHnoBR1eHQq4EoDavOTCH3FC3cPJDkc4CxWij3
	UBoTXHtJLs6Y/gFBHaPAoUbyRU50Ofme9bSrCF6BUa7rOf4Xp6ZgiWe1DUj1Lavlw7lSWfWNmSN
	mIyKQm4uGyW2Hl2TMVOE9cHdX40d5GPeH5y9ecHeidrEWLDLd6vqX6FVoVAyNMhNOkIeF0jSzZd
	OwR0vsv8MGUmhJWPUwOfTmAL8V7F+2nRhgm9pceseUXH+vbcJWnFcF111Lc9Q75sC7PMJHD1BJ0
	YnEKoDNvGrI8DZDRBO+wgHF5Qwl4E0zZHHNgn/98ixHiTiLgGGIgkZBZjMTK+L6F0sieY7/L68X
	6mapI26eCiWNNyrXuKvI/33cOJ9eyo6GTHnxnmSHLy+VED4WkCCeO1yOg2rQPsCEEuJpx+IqKoY
	5dQt/Jn8TQLnQPs1LqP0k+nduIEu345TCU38SS0dOn88LzQnbWNhFuMBLJE1EH8nH363vXPB7uI
	ZIQ15X/qDIArerRZHkl5M0F3SJrf0atGoLBZQooiOrwaEjoPJp/bgJpvLJTr4J1sNJ5qhT+uA5p
	QJcD2Z5/bYwMZxHLuFRDg6ePYEOnR3+Vj/mChvwjkTMgVNSWWwIifV21ZRJGLMTBl4Lqt8LZo3P
	fhE3u9Gqdz7HQeEY82S2dxe7BVoN4yc0zg2ppZ5BVUuSTJkot4fG6tfJ1HdncCGWRFTfvIznnz1
	0F+9C4lVRz2z9Rfl+0XBdbuS71F6eZEH0ZDVVuBxerKg==
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-386a0c0757fmr41835011eec.20.1796309114010;
        Thu, 03 Dec 2026 06:45:14 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm136523308eec.6.2026.12.03.06.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:45:13 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	gizero@gmail.com
Subject: Re: [PATCH] iio: adc: mcp320x: Fix scale of the MCP3301
Date: Thu,  3 Dec 2026 20:15:07 +0530
Message-ID: <20261203144507.338745-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203041911.99384-1-me@jakkapong.dev>
References: <20261203041911.99384-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:19:11AM +0700, Jakkapong Saksrisuwan wrote:
> The sign bit of the MCP3301 should not be counted toward resolution, so
> set it to 12.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
