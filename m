Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276079;
	b=wp+ivlYTn1oMQslfpF7zQ1ZVuC0tHcowAlv6OzGyV2bdJbtHj5vTL75LEEuIBp1onqb3
	 jAdp7babx1pTYtePKidUim9c5pfftoAL6Cl0oT8FTXIreKS2ZCxBdzvF9+u1XIfNT3gke
	 YxASmGRoRPrnoXqEBB2lrHdG8tlf3q74YZlAofbWPoI9mGH1oetnsn0tmMyh1PTmJFWG2
	 jA7PMMIFBjwMcn3WdNrqOFo27M6kSUTgqeByEEoiy7wCY9GZrrV3HpdFap4XCKwxcJW8+
	 3c/j/VaA988F8AfU24yXnH5iVW5+SDaydHWLtSgi5BKYLPR+3lW5ucfpVecH9yvk6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IDYKZMRR9qGuzPS28WcL3YPmI+8mMG+8M6IQKp1NAkU=;
	b=faGBmKEfgn/k9GOJ7UzgDEf2rUCFHphntP5i8HnWsd55FJ+yAsY8wyEKMGyQdR6ozaja
	 DElEUep9s2C+bW/itOs86B5Utix8cxeaFvD8cMLiGm0yiq8jUnB2oLiDsvYt9ndCWdKea
	 FcmywEAlkluuweLl8BQTQzKpHcPO8v7WIpyQSyr4jV56tPR31/Aizl5uyO9++ZgoEvmth
	 x5R0b5Yodn48uYCFDKShTXwN8MNG0qhiG8enritPBnwttPu4f2RSUu2n8FhFCdVjnVVoR
	 Y2txzBzP3s2VpuGDkN/wC09d1h2UKIclO7E2llU4DVWniI2mHz0sqXvEJXlDXDSnNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVZcY1Li;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C96606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVZcY1Li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754971F00936;
	Mon, 14 Dec 2026 19:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276078;
	bh=IDYKZMRR9qGuzPS28WcL3YPmI+8mMG+8M6IQKp1NAkU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jVZcY1LiCDwozBGxw26aKiFOTNHrlAYCM/m3W4cD9bkVqQ/PUDpBIvUeWBCp3/ymc
	 ech404H8I/G/yvaBsH5OWURtdY7NNjbWGEZ0nVn5iYh9vcSPb2/W7EPv5iBfxOnpuL
	 42lJnI2C3QhpZ0m0J073X2lOj/f9+SnOgAGRcJkFyy1evaJGeHndR5r4BrhgNQ/+KT
	 r6MsEppf1SfCsPRMKq6HwALHuIZwfxbnTsp9z+GGCPkxQdBEs54vxFadr0raYOm4rD
	 dHFEXXcSosUU29U3ZlydugsPg3BxqGXARVLcvw+YJMw35IXMSV5AxuG5kdBbw3v3eC
	 zugtRR1EEMLJQ==
Message-ID: <sashiko-outbox-269353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules
 in vmtest.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:21:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/liveupdate: empty TEST_MODULES expansion under set -u
  in mkinitrd()
- [Low] selftests/liveupdate: empty array expansions under set -u in
  vmtest.sh
--

commit 0a911d51bbbc886e0f329630e2bf09f2170ac407
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: Support kernel modules in vmtest.sh

This commit adds TEST_MODULES support to vmtest.sh so test definitions can
build kernel modules from TEST_GEN_MODS_DIR and include them in both
initrds.

> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing=
/selftests/liveupdate/vmtest.sh
> index 02c16b3ecf38f..3d7be794be6ef 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh

[ ... ]

> @@ -169,6 +179,18 @@ function mkinitrd() {
>  	$make_cmd -C "$test_dir" NOLIBC=3D1 OUTPUT=3D"$output" \
>  		KHDR_INCLUDES=3D"-I$headers_dir/include" "$init" "$test_binary"
> =20
> +	# Build the test modules against the test kernel, and place the ones
> +	# the test needs in both initrds
> +	: > "$extra_files"
> +	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
> +		$make_cmd -C "$test_dir" KDIR=3D"$build_dir" MO=3D"$output/modules" ge=
n_mods_dir
> +	fi
> +	for module in "${TEST_MODULES[@]}"; do
> +		ko=3D"$output/modules/$module.ko"
> +		[ -f "$ko" ] || fail "Module $module was not built"
> +		echo "file /$module.ko $ko 0644 0 0" >> "$extra_files"
> +	done

[Severity: Low]
Can expanding "${TEST_MODULES[@]}" here abort the script on Bash 4.2 and 4.=
3?

vmtest.sh runs with set -ue, and Bash before 4.4 (4.2 is the minimum in
Documentation/process/changes.rst) treats an empty array expansion as an
unbound variable error.  Any test without TEST_MODULES (such as
luo_kexec_simple) will fail here; moving the loop into the if block avoids =
it.

> +
>  	# init passes these to the test binary in both stages
>  	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"

[Severity: Low]
Do "${TEST_ARGS[*]}" here and "${TEST_QEMU_ARGS[@]}" in run_qemu() have the
same unbound variable failure on Bash 4.2 and 4.3?

Both arrays were added in commit "selftests/liveupdate: Support test
definitions in vmtest.sh" and default to empty, so tests leaving them unset
will also abort under set -ue on Bash before 4.4.

Guarding them with ${TEST_ARGS[*]+"${TEST_ARGS[*]}"} and
${TEST_QEMU_ARGS[@]+"${TEST_QEMU_ARGS[@]}"} avoids expanding empty arrays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D7
