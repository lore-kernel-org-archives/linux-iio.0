Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814281;
	b=IJMBpjkfgeVSDdLI7t5NeavPsEtrMi0qfYP+1z/imdkSj4fKnwUdTsV7KFfHRtlT2lIf
	 GBkuJKM2hIINP5e5Y2JlaVrC7rZDs9MiTLxkIv/tn+LxZmXGEBk0Lx3lzg6qjqXBc4rQu
	 aYoDJQ3v4Ux4KVZhjLV0vcqhABzN2aeNSlXgGLwCkELui5BO/+Ni76w/79kuQP6V0mZ38
	 l6KvWfGBogLaJOIuERpGgm8UjIBJ1OVjaIldg1fLPeMqMDuTQ1F1z5lpKPCMmw930gNIT
	 B0AuRgehFMK0WtJsNxBuGKsUSUW5wBuP2upruAnL7gp/fAY9xbMaJYftmroNOL7rMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814281;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tysO6rP+egCbeVvHVwhA2RG5TIHuxTai0TljTUwXz0Y=;
	b=Odb3sDbzeFyEhMd1EJ0EiYtJWi8GlmMSF6R3NKmXgyydNZJqm/CmBe9LjYVqH9oMkysV
	 NGW6I4el8dGwwsEago8htDsP8Lw7yNWAITJg8HRiXmm75d7Vq3/NIhtL+36z2VoB95xKQ
	 ymoHK/h3sIBZ3gql0wtf+6cvFrZ5hkCwnGmdNAERjl1ZQ/96k9tTam2Epk2jioV2QthVr
	 Np3jturEP00EJTloicpp7stYP3QyYsMVX3H8Zjol1y+U/TbR/xuXXtLILO9zgwyAysiCr
	 dTv5x5BhdCm5tYtZ+2tS4c1/nfZlUerYAk+wyHDfrKSaSzh/OND4JU5S7QHzPdJiEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C573sOFI;
	arc=none smtp.remote-ip=91.218.175.242
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EDF606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 11:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C573sOFI
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XEw2WNcAqGQgRPiUtfMFIX/M755RIwqg5kDRRW50SYM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814278; v=1; x=1797419078;
 b=C573sOFIqATk8YjTsqSg89jnCzxz8av8LNWPqqEoS1MKex7cxR9KyV5F98gF/L5j3IAdzGwv
 AwjcLEg1slIWQ0Wkhy5+FKL025aLTAdHzdhof3UBfWt+e6yGcb8NcXsg0IG1fJ71dRcysJkEB1I
 9Gl9abZFCq20DaSCoCXJ8NOM=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7852cc20640995b;
	Wed, 09 Dec 2026 11:04:38 +0000
X-Mizu-Trace-ID: b7852cc20640995b
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] iio: accel: stk8ba50: use a local device
 pointer
From: Siratul Islam <siratul.islam@linux.dev>
To: He Xin <hexin@hexin.host>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
In-Reply-To: <20261209-stk8ba50-mm-v2-2-15588f022d0b@hexin.host>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
 <20261209-stk8ba50-mm-v2-2-15588f022d0b@hexin.host>
Date: Wed, 09 Dec 2026 17:04:16 +0600
Message-Id: <179681425682.7483.6043673131795109176.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796814268; l=338;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=XEw2WNcAqGQgRPiUtfMFIX/M755RIwqg5kDRRW50SYM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QK/gQ+CPo6XLoHiZIYR+3MiAnpihmKrH+MkAvAZ0DPQdFwsyzBN+9oBzd8KdLGCWgDAEHlcWc0p
 EiwhWcrieEgs=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The probe function spells out &client->dev in every dev_err() and devm_*
> call.  Use the local pointer the mount matrix read already needs, which
> also brings those lines well inside 80 columns.
> 
> Signed-off-by: He Xin <hexin@hexin.host>
>

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

