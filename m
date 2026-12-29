Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548893;
	b=OTeuN+lwXKgZWmq6MaVE3WaLw0m9WlWExD5DJM5kGJJCOe6cCFbmO0z/8laIne+ojS5x
	 CCvZSKO/3FCdy3BSW+UdXxK1R/rMIsFU/BLvyGgy2PJGd58MbuEtBqI+EY4pS0zxuTXRh
	 50ZrBQ1iq+AOL3/wyPwgYk35h1nWRiGd9LZUkck5A077hCp9ws8GyySfQmYi7xNDBIapB
	 DWDcUVM0U8GAbe9muvG1H0T7d9cF7FqtIJ6Hu3tAcGtWeKLNbZHoZ4huNtje7O+ITK3AN
	 dYuhDO05utivX3CL51OZArJZLAqUQQfJX8myrmuTfjTHXTjkfEL5Y+KuL5GwIzHLBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548893;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=JF+FrFcmIQv5q1ET4DSJ+Am9wwaDuKHu/qNJuYICQyc=;
	b=a9g4umDBcncNnb7w1r9KobD3l+FHmdpl9M2qzBgxIQ/Mxjy1uMFe9MQQy/E52qUIL5Fw
	 9gp4UZ32w0B0d5OOIgcHGCOTX7QIDaG9DlOEGpcNq1Mv9psGVWZny1N2VRnHCtgiMSCdV
	 3Qh2KaJ6vDSp4qHbIs3MszeX+BwhwegDTTjRlk0UCzl+a4A9MTXuyZMqZtgj5Za+6nN2k
	 bnpCcnBT9XmLVq/UDv3m3QG4W/+OHHpryJnHBb9kEO3VtgARnNaXtaA0Sy2woODt/1Yv2
	 5FnQzav0Tr57pPKEsqdyNbL9cHeLgc4tV48hBAn1QwGz2x6FGKVoOBiESVge7AbyFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG8UqWCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC6160A2600;
	Tue, 29 Dec 2026 12:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG8UqWCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3811F000DB;
	Tue, 29 Dec 2026 12:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548893;
	bh=JF+FrFcmIQv5q1ET4DSJ+Am9wwaDuKHu/qNJuYICQyc=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=QG8UqWCOy/0ni2K6Q1yG+RFChrIlXFpiji1OEXq3+uChTQqixL9i7FAApzQqYbCtl
	 O9PSVTzNDh3vLzPFviTnlH9+wFhgrZuZbvm00Msm+GLRhuRv4yFpGkULE0Dct1Z2E9
	 dmtpBvrm8FVHy9XbtKkQATWr/Jlg6yt/KV7vxV0pgs3K58J4+oN0qK/YrvfFg+yL6g
	 qv4QTVO510MIcMctXtXcFJFyYI6YyzwKQg3PoImQr6BEGv6Imt5TEhMiVEvSRbYSk+
	 aqzXj4/5IeDIZOyUqrOYZl2DXhIzPNWRUJqRnTk9H1iD/TRNyX+7TP8jqeDQ0OEI5M
	 5t/KOc+zFGs5Q==
Date: Tue, 29 Dec 2026 06:54:51 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: nuno.sa@analog.com, krzk+dt@kernel.org, devicetree@vger.kernel.org, 
 dlechner@baylibre.com, andy@kernel.org, jic23@kernel.org, 
 conor+dt@kernel.org, linux-iio@vger.kernel.org
To: Akshat Chandra <notmissinge@gmail.com>
In-Reply-To: <20261229094756.105166-2-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
 <20261229094756.105166-2-notmissinge@gmail.com>
Message-Id: <179854885465.1458688.1682944433883125777.robh@kernel.org>
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41


On Tue, 29 Dec 2026 15:17:54 +0530, Akshat Chandra wrote:
> Add a Device Tree binding for the Sensirion SGP41 VOC and NOx gas
> sensor. Document its compatible string, I2C address, optional VDD
> supply, and an example node.
> 
> Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
> ---
>  .../iio/chemical/sensirion,sgp41.yaml         | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml:18:12: [error] syntax error: mapping values are not allowed here (syntax)

dtschema/dtc warnings/errors:
./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: ignoring, error parsing file
make[2]: *** Deleting file 'Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.example.dts'
Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: YAML parse error: mapping values are not allowed in this context at line 18 column 12
make[2]: *** [Documentation/devicetree/bindings/Makefile:26: Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.example.dts] Error 1
make[2]: *** Waiting for unfinished jobs....
./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: ./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: YAML parse error: mapping values are not allowed in this context at line 18 column 12
./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml: error loading YAML: mapping values are not allowed here
  in "./Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml", line 18, column 12
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1714: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261229094756.105166-2-notmissinge@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

