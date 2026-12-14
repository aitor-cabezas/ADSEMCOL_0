include("PlotResults.jl")

function fResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=5.4, h::Float64=6.5)

    #Residual vs iters

    SCvv1   =   NaN

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

    elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

    elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

    elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

    elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

    elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        fvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["fnorms"])
            push!(fvv1, aux[1])
        end

        vviter = Vector{Vector{Int}}()

        for ii=1:length(fvv1)
            push!(vviter, collect(0:length(fvv1[ii])-1))
        end

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.2,
            left    = 1.3,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["2-L", "2-R", "1-L", "1-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], fvv1[ii], color=colorv[ii], linewidth=0.5, linestyle="solid", marker="s", markersize=3.5,label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("||f||"))
        xlabel(latexstring("nIters"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase).png", dpi=800, pad_inches=0)
        end

end

function gResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=5.4, h::Float64=6.5)

    #Preconditioned residual vs iters

    SCvv1   =   NaN

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

    elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

    elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

    elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

    elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

    elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        gvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["gnorms"])
            push!(gvv1, aux[1])
        end

        vviter = Vector{Vector{Int}}()

        for ii=1:length(gvv1)
            push!(vviter, collect(0:length(gvv1[ii])-1))
        end

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.2,
            left    = 1.3,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["2-L", "2-R", "1-L", "1-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], gvv1[ii], color=colorv[ii], linewidth=0.5, linestyle="solid", marker="s", markersize=3.5,label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("||g||"))
        xlabel(latexstring("nIters"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase).png", dpi=800, pad_inches=0)
        end

end

function errsPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=5.4, h::Float64=6.5)

    #u-u_exact vs nIters

    SCvv1   =   NaN

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

        elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

        elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

        elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

        elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

        elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

    errsvv1 = Vector{Vector{Float64}}()

    for ii=1:length(SCvv1[1])
        aux = GetVbles(SCvv1[1][ii], ["errs"])
        push!(errsvv1, aux[1])
    end

    vviter = Vector{Vector{Int}}()

    for ii=1:length(errsvv1)
        push!(vviter, collect(0:length(errsvv1[ii])-1))
    end

    PyPlotFigure(
        w       = w,
        h       = h,
        bottom  = 1.1,
        top     = 0.2,
        left    = 1.3,
        right   = 0.4
        )
    colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
    labels                      = ["2-L", "2-R", "1-L", "1-R"]
    for ii=1:length(SCvv1[1])
        semilogy(vviter[ii], errsvv1[ii], color=colorv[ii], linewidth=0.5, linestyle="solid", marker="s", markersize=3.5, label=labels[ii])
    end
    legend()
    ax = gca()

    for label in ax.get_xticklabels(which="minor")
        if occursin("6", label.get_text())
            label.set_visible(false)
        end
    end
    ylabel(latexstring("||u-u_exact||"))
    xlabel(latexstring("nIters"))
    tick_params(axis="both", which="both", labelsize=7.0)
    grid("on")
    if SaveFig
        savefig("$(FigUbi)SC$(StudyCase).png", dpi=800, pad_inches=0)
    end

end
